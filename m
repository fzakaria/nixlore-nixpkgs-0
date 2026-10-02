From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] nixos/testing/hardcoded-secret: describe how secrets are written
Date: Fri, 02 Oct 2026 15:53:46 +0000
Message-ID: <569488.patch.0eb5d5f15b2a@nixpkgs.nixlore.dev>
In-Reply-To: <569488@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488/commits/0eb5d5f15b2a7a8adcb3ba776dead1700dd571c4
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The description of `fileSecrets` did not tell when and how the provider
writes each secret. Add this to the description, so that the option
documentation has the behavior of the provider.
---
 nixos/modules/testing/hardcoded-secret.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/testing/hardcoded-secret.nix b/nixos/modules/testing/hardcoded-secret.nix
index 184e16719fdd..993475f34974 100644
--- a/nixos/modules/testing/hardcoded-secret.nix
+++ b/nixos/modules/testing/hardcoded-secret.nix
@@ -37,6 +37,12 @@ in
         while this module set runtime permissions on the file.
         This makes the tests more accurate, ensuring the permissions
         set by the contract consumer are correct.
+
+        For each entry, a service writes `providerOptions.content` to `response.path`,
+        with the `mode`, `owner` and `group` from `request`.
+        The service runs after `systemd-sysusers` or `userborn`, and before `sysinit.target`,
+        thus the file exists before the services that use it start.
+        The content is also in the Nix store, where each user can read it.
       '';
       example = lib.literalExpression ''
         {
