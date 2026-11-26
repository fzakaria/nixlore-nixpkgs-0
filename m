From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] common-updater/list-directory-versions: support prefix like "v" before version
Date: Thu, 26 Nov 2026 23:55:38 +0000
Message-ID: <593913.patch.42543ef133de@nixpkgs.nixlore.dev>
In-Reply-To: <593913@nixpkgs.nixlore.dev>
References: <593913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593913/commits/42543ef133de3643680b3c793bc1da2d1fd92507
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/common-updater/directory-listing-updater.nix   | 4 +++-
 pkgs/common-updater/scripts/list-directory-versions | 4 +++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/common-updater/directory-listing-updater.nix b/pkgs/common-updater/directory-listing-updater.nix
index a779e5c40d3d..055a58fe20a1 100644
--- a/pkgs/common-updater/directory-listing-updater.nix
+++ b/pkgs/common-updater/directory-listing-updater.nix
@@ -32,5 +32,7 @@ genericUpdater {
     ;
   versionLister = "${common-updater-scripts}/bin/list-directory-versions ${
     lib.optionalString (url != null) "--url=${lib.escapeShellArg url}"
-  } ${lib.optionalString (extraRegex != null) "--extra-regex=${lib.escapeShellArg extraRegex}"}";
+  } ${lib.optionalString (extraRegex != null) "--extra-regex=${lib.escapeShellArg extraRegex}"} ${
+    lib.optionalString (rev-prefix != null) "--rev-prefix=${lib.escapeShellArg rev-prefix}"
+  }";
 }
diff --git a/pkgs/common-updater/scripts/list-directory-versions b/pkgs/common-updater/scripts/list-directory-versions
index a6a816d154a5..99f6f7dabadb 100755
--- a/pkgs/common-updater/scripts/list-directory-versions
+++ b/pkgs/common-updater/scripts/list-directory-versions
@@ -27,6 +27,7 @@ parser.add_argument("--url", help="url of the page that lists the package versio
 parser.add_argument("--file", help="file name for writing debugging information")
 
 parser.add_argument("--extra-regex", help="additional regex to filter versions with")
+parser.add_argument("--rev-prefix", help="prefix before the numeric version")
 
 
 if __name__ == "__main__":
@@ -61,7 +62,8 @@ if __name__ == "__main__":
         link_url = link.get("href", None)
         if link_url is not None:
             match = re.fullmatch(
-                rf"(.*/)?{args.pname}[-_]([\d.]+?(-[\d\w.-]+?)?)(\.tar)?(\.[^.]*)", link_url
+                rf"(.*/)?{args.pname}[-_]({args.rev_prefix or ""}[\d.]+?(-[\d\w.-]+?)?)(\.tar)?(\.[^.]*)",
+                link_url
             )
             if match:
                 version = match.group(2)
