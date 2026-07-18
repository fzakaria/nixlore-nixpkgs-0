From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/grub: add test cases
Date: Sat, 18 Jul 2026 11:50:10 +0000
Message-ID: <542581.c5011140312@nixpkgs.nixlore.dev>
In-Reply-To: <542581@nixpkgs.nixlore.dev>
References: <542581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542581#issuecomment-5011140312
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran these tests against GRUB 2.14 (per https://github.com/NixOS/nixpkgs/pull/481112). The hash-password test failed, because an assertion string had changed, so I've updated this test so the assertion works with GRUB 2.12 and GRUB 2.14. These tests will now pass if/when https://github.com/NixOS/nixpkgs/pull/481112 is merged.

I've squashed that into the PR, but the diff was this:

```
diff --git a/nixos/tests/grub/hashed-password.nix b/nixos/tests/grub/hashed-password.nix
index 1e6c5b2fd0c7..7a1291ca6e3e 100644
--- a/nixos/tests/grub/hashed-password.nix
+++ b/nixos/tests/grub/hashed-password.nix
@@ -60,7 +60,7 @@
     grub_select_all_configurations()
     with subtest("Invalid hashedPassword credentials are rejected"):
         grub_login_as("bob", "wrongsecret")
-        machine.wait_for_console_text("error: access denied.")
+        machine.wait_for_console_text("access denied")

     grub_select_all_configurations()
     with subtest("Valid hashedPassword credentials are accepted"):
```
