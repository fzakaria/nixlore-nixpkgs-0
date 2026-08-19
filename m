From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/account-utils: Error message displayed on login
Date: Wed, 19 Aug 2026 16:04:55 +0000
Message-ID: <554085.c5344744077@nixpkgs.nixlore.dev>
In-Reply-To: <554085@nixpkgs.nixlore.dev>
References: <554085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554085#issuecomment-5344744077
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am confused, i can't reproduce this when adjusting our systemd-homed test to use account-utils:
```diff
diff --git a/nixos/tests/systemd-homed.nix b/nixos/tests/systemd-homed.nix
index f0a45f21d591..1fd5ddab6256 100644
--- a/nixos/tests/systemd-homed.nix
+++ b/nixos/tests/systemd-homed.nix
@@ -15,6 +15,7 @@ in
           homed.enable = true;
           openssh.enable = true;
         };
+        security.account-utils.enable = true;
 
         # Prevent nixbld users from showing up as regular users, required for
         # first boot prompt
@@ -31,6 +32,7 @@ in
           homed.enable = true;
           userdbd.silenceHighSystemUsers = true;
         };
+        security.account-utils.enable = true;
 
         # Regular user, should prevent first boot prompt
         users.users.test-normal-user = {
```

Do you have a reproducer?
