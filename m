From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm_1_7: 1.7.1 -> 1.7.3
Date: Fri, 22 Aug 2025 15:03:05 +0000
Message-ID: <434044.c3214695213@nixpkgs.nixlore.dev>
In-Reply-To: <434044@nixpkgs.nixlore.dev>
References: <434044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434044#issuecomment-3214695213
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change to the non-provisioning tests can reproduce it:

```diff
diff --git a/nixos/tests/kanidm.nix b/nixos/tests/kanidm.nix
index 9d918f156b2c..1a59cc04f554 100644
--- a/nixos/tests/kanidm.nix
+++ b/nixos/tests/kanidm.nix
@@ -104,6 +104,9 @@ in
       with subtest("Recover idm_admin account"):
           idm_admin_password = server.succeed("su - kanidm -c 'kanidmd recover-account -c ${serverConfigFile} idm_admin 2>&1 | rg -o \'[A-Za-z0-9]{48}\' '").strip().removeprefix("'").removesuffix("'")
 
+      with subtest("Recover idm_admin account again"):
+          idm_admin_password = server.succeed("su - kanidm -c 'kanidmd recover-account -c ${serverConfigFile} idm_admin 2>&1 | rg -o \'[A-Za-z0-9]{48}\' '").strip().removeprefix("'").removesuffix("'")
+
       with subtest("Test CLI login"):
           client.wait_until_tty_matches("1", "login: ")
           client.send_chars("root\n")
```

I'll file a bug upsteam.
