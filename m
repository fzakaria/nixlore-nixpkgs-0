From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.licenses: SPDX exceptions override the license
Date: Fri, 02 Oct 2026 13:34:38 +0000
Message-ID: <569454.patch.27afc5e29096@nixpkgs.nixlore.dev>
In-Reply-To: <569454@nixpkgs.nixlore.dev>
References: <569454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569454/commits/27afc5e2909682e7f09fea14714d01b8e2a1fdcd
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The semantics of SPDX exceptions, added using the "WITH" operator, are
that they can change clauses from the license or add new ones. An
exception could change the entire license, it overrides it.

`handleComplexProperty` recursed for licenses with exceptions, combining
the result with `&&`. This means the exception can only override boolean
properties to be more false. This is clearly not the intended semantics.

Ideally exceptions would only define the properties that they want to
override but the intended way to create them seems to be `mkLicense`,
which sets all the properties to default values. This makes it
impossible to detect whether an exception means to override a certain
property or is just set to the default. (An override could be equal to
the default if the license is different from the default so we cannot
detect equality with default values to determine intent to override.)

The only way to respect exceptions as overriding the license they apply
to is to only check the exception.
---
 lib/licenses/helpers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/licenses/helpers.nix b/lib/licenses/helpers.nix
index 34f34303e046..8839a23e8141 100644
--- a/lib/licenses/helpers.nix
+++ b/lib/licenses/helpers.nix
@@ -17,7 +17,7 @@ let
       else
         throw "Unknown license operator"
     else if license.licenseType == "exception" then
-      evaluateSubProperty license.license && evaluateSubProperty license.exception
+      evaluateSubProperty license.exception
     else if license.licenseType == "plus" then
       evaluateSubProperty license.license
     else
