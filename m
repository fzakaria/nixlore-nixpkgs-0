From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `meta.broken` not populated from `meta.problems`?
Date: Fri, 06 Nov 2026 13:23:05 +0000
Message-ID: <580965.c6685848076@nixpkgs.nixlore.dev>
In-Reply-To: <580965@nixpkgs.nixlore.dev>
References: <580965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580965#issuecomment-6685848076
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The grouping done in the code was working by accident as the `name` of the problem instance was always `broken` during testing whilst the `kind` is what we should be checking on. The below patch fixes it and I'll open a PR with proper test cases as soon as I've written them.

```patch
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 69a8583a23cd..42bffbc33de4 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -473,7 +473,7 @@ let
       teamsPosition = unsafeGetAttrPos "teams" (attrs.meta or { });
 
       problems = completeMetaProblems' attrs;
-      problemsGroupedByKind = groupBy (p: p.name) (
+      problemsGroupedByKind = groupBy (p: p.problem.kind) (
         mapAttrsToList (name: problem: {
           inherit name;
           inherit problem;
```

WIth this patch it comes out as expected:

```shell
nix-repl> :p python311Packages.aiohomematic.meta.problems 
{
  unsupportedPython = {
    kind = "broken";
    message = "aiohomematic-2026.11.1 not supported for interpreter python3.11";
  };
}

nix-repl> :p python311Packages.aiohomematic.meta.broken  
true
```
