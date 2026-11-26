From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/build-helpers: correct makeDesktopItem inputs
Date: Thu, 26 Nov 2026 19:55:28 +0000
Message-ID: <593799.patch.8262921f25d6@nixpkgs.nixlore.dev>
In-Reply-To: <593799@nixpkgs.nixlore.dev>
References: <593799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593799/commits/8262921f25d6cb7d72e524906fc904f84b4608c1
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (GPT-6.2 Sol)
---
 doc/build-helpers/trivial-build-helpers.chapter.md | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
index 5fcd825b30fb..5bf5a33a8c32 100644
--- a/doc/build-helpers/trivial-build-helpers.chapter.md
+++ b/doc/build-helpers/trivial-build-helpers.chapter.md
@@ -233,7 +233,8 @@ This function is usually used to add desktop items to a package through the `cop
 
 `makeDesktopItem` takes an attribute set that accepts most values from the [XDG specification](https://specifications.freedesktop.org/desktop-entry-spec/latest/ar01s06.html).
 
-All recognised keys from the specification are supported with the exception of the "Hidden" field. The keys are converted into camelCase format, but correspond 1:1 to their equivalent in the specification: `genericName`, `noDisplay`, `comment`, `icon`, `onlyShowIn`, `notShowIn`, `dbusActivatable`, `tryExec`, `exec`, `path`, `terminal`, `mimeTypes`, `categories`, `implements`, `keywords`, `startupNotify`, `startupWMClass`, `url`, `prefersNonDefaultGPU`.
+All recognised keys from the specification are supported with the exception of the "Hidden" field.
+The following arguments use camelCase and correspond to keys in the specification: `genericName`, `noDisplay`, `comment`, `icon`, `onlyShowIn`, `notShowIn`, `dbusActivatable`, `tryExec`, `exec`, `path`, `terminal`, `mimeTypes`, `categories`, `implements`, `keywords`, `startupNotify`, `startupWMClass`, `url`, `prefersNonDefaultGPU`, `singleMainWindow`.
 
 The "Version" field is hardcoded to the version `makeDesktopItem` currently adheres to.
 
@@ -251,9 +252,10 @@ The following fields are either required, are of a different type than in the sp
 
 : Corresponds to the "Name" field of the specification.
 
-`actions` (List of Attribute set; _optional_)
+`actions` (Attribute set; _optional_)
 
-: A list of attribute sets {name, exec?, icon?}
+: An attribute set keyed by action ID.
+  Each action requires `name` and can also specify `exec` and `icon`.
 
 `extraConfig` (Attribute set; _optional_)
 
