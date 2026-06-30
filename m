From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [RFC] Handling the loss of overridability during by-name migrations
Date: Tue, 30 Jun 2026 21:44:58 +0000
Message-ID: <537188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537188
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many of the remaining packages in `all-packages.nix` consist of just a modification of another package:

```
package = with python3Packages; toPythonApplication package;
package-gui = package.override { withGUI = true; };
```

However, these packages have so far largely not been migrated because of changes in the override interface. When migrated trivially, as described in option 2, users lose the ability to `.override` these packages and will receive hard errors if they attempt to.

This issue presents some options to resolve this problem, in the hope of facilitating discussion and allowing us to continue with the migration.

# Available Options
## 1. Status Quo
Keep simple aliases in `all-packages.nix` indefinitely.

Upside: No loss in functionality; avoids replacing single lines with multiple line files.
Downside: Makes it somewhat harder to find where a package is defined; ends the goal of trying to eliminate all-packages entirely (as defined in the original RFC).
## 2. Trivial migrations
```
{
  package,
}:

package.override {
  attribute = true;
}
```

Upside: Simple; easy to understand.
Downside: Users who did `.override` on the previous package within `all-packages.nix` will receive hard errors, because the override is now applying to the alias rather than the package itself.
## 3. Passthrough pattern
Credit to guylamar2006 here, who as far as I can see is the originator of this pattern.
```
{
  package,
  ...
}@args:

package.override (
  {
    attribute = true;
  }
  // removeAttrs args [ "package" ]
)
```

Upside: No loss in functionality; allows full migration to by-name.
Downside: Longer; slightly harder to understand; potential performance penalty.

This pattern already exists in-tree for some packages, although some committers have expressed uncertainty.
## 4. Mix of 2 + 3
Use 3 only where packages existed in all-packages, to avoid breaking users. For new aliases, use option 2 to avoid locking us in for the future.

Upside: No breakage; allows migration to continue immediately.
Downside: Creates inconsistency likely to be confusing, both for contributors adding new packages, and for users wondering why some overrides work and others fail.
## 5. Modified override function
###### (Proposed by [Rhendric](https://github.com/NixOS/nixpkgs/issues/537188#issuecomment-6160132001).)
By modifying the override function, we can set things up so that any arguments which aren't asked for in the outer package are automatically passed to the inner package.

Upside: Maintains the simple pattern of option 2, immediately makes all existing option 2 patterns overrideable.
Downside: Very slight breaking change.
## N. Your Solution Here
What other ideas haven't I heard of?
# Opt. 2 vs. Opt. 3 on Variants
One other important difference between 3 and 4 is how they handle overrides of package variants. Consider a simple `package` with a `packageMinimal` variant.

Under option 3, a user who wants the minimal package with only a single extra feature enabled can simply enable that feature like so:

```
packageMinimal.override { withFeatureB = true; }
```

Then, even when the package adds `withFeatureC` enabled by default, the minimal variant will still disable this feature and the user's package will not grow. The same mechanism exists in reverse for `packageFull` variants. The user's package never grows beyond the components they have specifically enabled.

However, under option 2, these variants would not be able to be overridden. Thus, a user who wants the package above would have to disable the unwanted components manually:

```
package.override {
  withFeatureA = false;
  withFeatureB = false;
  withFeatureC = true;
}
```

This would produce an identical derivation. However, once the package expands and adds `withFeatureD`, the derivation changes: because the feature is enabled by default, the user's package will grow to include it unless the user takes note and specifically disables it.

This section is not included in the listed upsides/downsides above because some committers have disagreed on whether these variants should be allowed to be overridden.
# Related Work
`toPythonApplication` migration attempts: #454559, #519258
Package variant migration attempt (using option 3): #532221

---
GitHub: https://github.com/NixOS/nixpkgs/issues/537188
