From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 2026.516.143833 -> 2026.914.233613
Date: Sat, 19 Sep 2026 14:40:04 +0000
Message-ID: <533497.c5742739214@nixpkgs.nixlore.dev>
In-Reply-To: <533497@nixpkgs.nixlore.dev>
References: <533497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533497#issuecomment-5742739214
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

approved prematurely; looks like the nixos test is failing because the pairing pattern changed in this version. something like this seems to unbreak it.

```
diff --git a/nixos/tests/sunshine.nix b/nixos/tests/sunshine.nix
index 80f8e96b89eb..223b62136968 100644
--- a/nixos/tests/sunshine.nix
+++ b/nixos/tests/sunshine.nix
@@ -29,6 +29,7 @@

       environment.systemPackages = with pkgs; [
         gxmessage
+        jq
       ];

     };
@@ -65,7 +66,13 @@
     moonlight.wait_for_console_text("Executing request.*pair")

     # respond to pairing request from sunshine
-    sunshine.succeed("curl --fail --insecure -u sunshine:sunshine -H 'Content-Type: application/json' -d '{\"pin\":\"1234\",\"name\":\"sunshine\"}' https://localhost:47990/api/pin")
+    pairing_id = sunshine.wait_until_succeeds(
+        "curl --fail --insecure -u sunshine:sunshine https://localhost:47990/api/pin | jq -er '.pairings[0].id'",
+        timeout=30,
+    ).strip()
+    sunshine.succeed(
+        f"curl --fail --insecure -u sunshine:sunshine -H 'Content-Type: application/json' -d '{{\"pairing_id\":\"{pairing_id}\",\"pin\":\"1234\",\"name\":\"sunshine\"}}' https://localhost:47990/api/pin | jq -e '.status == true'"
+    )

     # wait until pairing is complete
     moonlight.wait_for_console_text("Executing request.*phrase=pairchallenge")
```
