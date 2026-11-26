From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] common-updater/update-source-version: split an error case
Date: Thu, 26 Nov 2026 23:49:03 +0000
Message-ID: <593910.patch.0a41de17ee0b@nixpkgs.nixlore.dev>
In-Reply-To: <593910@nixpkgs.nixlore.dev>
References: <593910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593910/commits/0a41de17ee0b9129181f6b080cb463e62456d391
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script already fails if replacing the current hash with a temporary hash does not change the file.

If the previous update attempt failed for whatever reasons, the reason for the file not changing is that the temporary hash is already the current hash.

As this is confusing to debug, make the message explicit for this case.
---
 pkgs/common-updater/scripts/update-source-version | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/common-updater/scripts/update-source-version b/pkgs/common-updater/scripts/update-source-version
index a4eb31550f91..6a42c0c0dd43 100755
--- a/pkgs/common-updater/scripts/update-source-version
+++ b/pkgs/common-updater/scripts/update-source-version
@@ -239,6 +239,10 @@ if [[ -n "$newUrl" ]]; then
     fi
 fi
 
+if test "$oldHash" = "$tempHash"; then
+    die "Unexpected: source hash of '$attr' is already a temporary hash."
+fi
+
 sed -i.cmp "$nixFile" -re "s|\"$oldHashEscaped\"|\"$tempHash\"|"
 if cmp -s "$nixFile" "$nixFile.cmp"; then
     die "Failed to replace source hash of '$attr' to a temporary hash!"
