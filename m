From: "Luca Ruperto" <lukelr2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs-lint: parse meta.maintainers list of attrsets
Date: Thu, 13 Aug 2026 11:14:25 +0000
Message-ID: <552249.patch.ea038956cd34@nixpkgs.nixlore.dev>
In-Reply-To: <552249@nixpkgs.nixlore.dev>
References: <552249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552249/commits/ea038956cd34168d2745201df8dbfd8a414d50dd
X-GitHub-Login: lnk3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on nix internal xml parsing.
`nix-env --query --meta --xml` returned a bogus value before
https://github.com/NixOS/nix/pull/16299
---
 maintainers/scripts/nixpkgs-lint.pl | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/maintainers/scripts/nixpkgs-lint.pl b/maintainers/scripts/nixpkgs-lint.pl
index 43fb39413613..401d54e111a0 100755
--- a/maintainers/scripts/nixpkgs-lint.pl
+++ b/maintainers/scripts/nixpkgs-lint.pl
@@ -66,6 +66,23 @@ foreach my $attr (sort keys %{$info->{item}}) {
         @maintainers = map { $_->{value} } @{$x->{string}};
     } elsif (defined $x->{value}) {
         @maintainers = ($x->{value});
+    } elsif (defined $x->{list}) {
+        my $list = $x->{list}[0];
+        if (defined $list->{string}) {
+            @maintainers = map { $_->{value} } @{$list->{string}};
+        } elsif (defined $list->{attrs}) {
+            foreach my $maintainerAttrs (@{$list->{attrs}}) {
+                my $maintainerLabel = "";
+                if (defined $maintainerAttrs->{attr}) {
+                    foreach my $maintainerField (@{$maintainerAttrs->{attr}}) {
+                        if (defined $maintainerField->{string}) {
+                            $maintainerLabel .= $maintainerField->{string}[0]->{value} . " ";
+                        }
+                    }
+                }
+                push @maintainers, $maintainerLabel || "present";
+            }
+        }
     }
 
     if (defined $maintainer && scalar(grep { $_ =~ /$maintainer/i } @maintainers) == 0) {
