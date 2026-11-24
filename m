From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/3proxy: use systemd LoadCredential with DynamicUser for usersFile
Date: Tue, 24 Nov 2026 17:09:45 +0000
Message-ID: <591669.rc4683703186@nixpkgs.nixlore.dev>
In-Reply-To: <591669.patch.5891ed38acbe@nixpkgs.nixlore.dev>
References: <591669@nixpkgs.nixlore.dev> <591669.patch.5891ed38acbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591669#discussion_r4683703186
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/3proxy.nix b/nixos/tests/3proxy.nix
> @@ -158,6 +157,16 @@
>      peer1.wait_for_unit("3proxy.service")
>      peer1.wait_for_open_port(9999)
>  
> +    # 3proxy.passwd is owned by root and is not directly accessible to the service account.
> +    peer3.succeed("""
> +        install -o root -g root -m 0400 /dev/null /etc/3proxy.passwd
> +        printf '%s\\n' 'admin:CR:$1$.GUV4Wvk$WnEVQtaqutD9.beO5ar1W/' > /etc/3proxy.passwd
> +    """)

It's kinda ugly, how about this instead?
```patch
diff --git a/nixos/tests/3proxy.nix b/nixos/tests/3proxy.nix
index a1e26c097977..991c95e2baba 100644
--- a/nixos/tests/3proxy.nix
+++ b/nixos/tests/3proxy.nix
@@ -119,7 +119,14 @@
             }
           ];
         };
-        systemd.services."3proxy".wantedBy = lib.mkForce [ ];
+        systemd.tmpfiles.settings."3proxy-passwd" = {
+          "/etc/3proxy.passwd"."f+" = {
+            user = "root";
+            group = "root";
+            mode = "0400";
+            argument = "admin:CR:$1$.GUV4Wvk$WnEVQtaqutD9.beO5ar1W/";
+          };
+        };
         services._3proxy = {
           enable = true;
           usersFile = "/etc/3proxy.passwd";
@@ -157,16 +164,6 @@
     peer1.wait_for_unit("3proxy.service")
     peer1.wait_for_open_port(9999)

-    # 3proxy.passwd is owned by root and is not directly accessible to the service account.
-    peer3.succeed("""
-        install -o root -g root -m 0400 /dev/null /etc/3proxy.passwd
-        printf '%s\\n' 'admin:CR:$1$.GUV4Wvk$WnEVQtaqutD9.beO5ar1W/' > /etc/3proxy.passwd
-    """)
-    peer3.succeed("test -f /etc/3proxy.passwd")
-    peer3.succeed("test \"$(stat -c '%U:%G:%a' /etc/3proxy.passwd)\" = 'root:root:400'")
-    peer3.systemctl("start 3proxy.service")
-    peer3.wait_for_unit("3proxy.service")
-
     # test none auth
     peer0.succeed(
         "${pkgs.wget}/bin/wget -e use_proxy=yes -e http_proxy=http://192.168.0.2:3128 -S -O /dev/null http://216.58.211.112:9999"
@@ -192,6 +189,10 @@
         "${pkgs.wget}/bin/wget -e use_proxy=yes -e http_proxy=http://192.168.0.3:3128 -S -O /dev/null http://127.0.0.1:9999"
     )

+    # 3proxy.passwd is owned by root and is not directly accessible to the service account.
+    peer3.succeed("test -f /etc/3proxy.passwd")
+    peer3.succeed("test \"$(stat -c '%U:%G:%a' /etc/3proxy.passwd)\" = 'root:root:400'")
+
     peer3.wait_for_unit("3proxy.service")
     peer3.wait_for_open_port(9999)
```
