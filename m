From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-confinement: Fix with template units
Date: Tue, 02 Dec 2025 20:58:21 +0000
Message-ID: <464709.c3603933670@nixpkgs.nixlore.dev>
In-Reply-To: <464709@nixpkgs.nixlore.dev>
References: <464709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464709#issuecomment-3603933670
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I compared the tests and I think the difference between them is that my initial test has the 1st client exit *before* the 2nd client calls fortune. Your test has all clients call fortune, and only then do they all exit.

With this adjustment the test fails without the fix, and passes with the fix:

```diff
diff --git a/nixos/tests/systemd-confinement/default.nix b/nixos/tests/systemd-confinement/default.nix
index 64c2229baa0a..fea2e5e20c45 100644
--- a/nixos/tests/systemd-confinement/default.nix
+++ b/nixos/tests/systemd-confinement/default.nix
@@ -245,19 +245,18 @@ import ../make-test-python.nix {
                 run([
                   'systemctl', 'start', f'concurrent@{counter}.service'
                 ], check=True)
+                clients.append((counter, client := server.accept()[0]))
                 counter += 1
 
-                clients.append(client := server.accept()[0])
                 client.sendall(b'hello')
 
-              for client in clients:
+              for i, client in clients:
                 client.sendall(b'please run')
-
-              for client in clients:
                 assert client.recv(2) == b'ok'
-
-              for client in clients:
                 client.sendall(b'goodbye')
+                run([
+                  'systemctl', 'stop', f'concurrent@{i}.service'
+                ], check=True)
           '';
         };
```

So I assume the problem is that when the 1st client exits, it unmounts all of the bind mounts, and by the time the 2nd client calls `fortune`, it's not there anymore (haven't verified that though).
