From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] types.record: improve default merging
Date: Fri, 09 Oct 2026 09:19:24 +0000
Message-ID: <572067.patch.6f464723e1f5@nixpkgs.nixlore.dev>
In-Reply-To: <572067@nixpkgs.nixlore.dev>
References: <572067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572067/commits/6f464723e1f5ad79019fa6039c8b3ce294775fc3
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types/record.nix | 21 +++++----------------
 1 file changed, 5 insertions(+), 16 deletions(-)

diff --git a/lib/types/record.nix b/lib/types/record.nix
index 849272e3899a..b07c612c1c7d 100644
--- a/lib/types/record.nix
+++ b/lib/types/record.nix
@@ -67,9 +67,8 @@ let
             builtins.addErrorContext "while evaluating the field `${fieldName}' of option `${showOption loc}'" (
               (mergeDefinitions (loc ++ [ fieldName ]) fieldOption.type (
                 data.${fieldName} or [ ]
-                # FIXME: isn't this handled by `mergeDefinitions` already?
                 ++ optional (fieldOption ? default) {
-                  value = fieldOption.default;
+                  value = lib.mkOptionDefault fieldOption.default;
                   file = "the default value of option ${showOption loc}";
                 }
               )).mergedValue
@@ -77,22 +76,12 @@ let
           ) fields';
           optionalFieldValues = lib.concatMapAttrs (
             fieldName: fieldOption:
+            let
+              opt = mergeDefinitions (loc ++ [ fieldName ]) fieldOption.type (data.${fieldName} or [ ]);
+            in
             builtins.addErrorContext
               "while evaluating the optional field `${fieldName}' of option `${showOption loc}'"
-              (
-                let
-                  opt = mergeDefinitions (loc ++ [ fieldName ]) fieldOption.type (
-                    data.${fieldName} or [ ]
-                    # TODO: surely defaults make no sense for optional fields?
-                    # And doesn't mergeDefinitions do this internally, anyway?
-                    ++ optional (fieldOption ? default) {
-                      value = fieldOption.default;
-                      file = "the default value of option ${showOption loc}";
-                    }
-                  );
-                in
-                lib.optionalAttrs opt.isDefined { ${fieldName} = opt.mergedValue; }
-              )
+              (lib.optionalAttrs opt.isDefined { ${fieldName} = opt.mergedValue; })
           ) optionalFields';
           extraData = removeAttrs data (attrNames fields' ++ attrNames optionalFields');
         in
