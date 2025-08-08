From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: Fix dangling symlinks build failure
Date: Fri, 08 Aug 2025 02:10:40 +0000
Message-ID: <426971.c3166345292@nixpkgs.nixlore.dev>
In-Reply-To: <426971@nixpkgs.nixlore.dev>
References: <426971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426971#issuecomment-3166345292
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andersk Just to finish my report, I can confirm vagrant built without the check disabled with the following diff
```diff
diff --git a/pkgs/development/ruby-modules/gem/nix-bundle-install.rb b/pkgs/development/ruby-modules/gem/nix-bundle-install.rb
index b0be71102c38..c346cb7418fb 100644
--- a/pkgs/development/ruby-modules/gem/nix-bundle-install.rb
+++ b/pkgs/development/ruby-modules/gem/nix-bundle-install.rb
@@ -155,7 +155,7 @@ def copy_to(destination, submodules=false)
 # Write out metadata
 meta = "#{out}/nix-support/gem-meta"
 FileUtils.mkdir_p(meta)
-FileUtils.ln_s(spec.loaded_from.to_s, "#{meta}/spec")
+FileUtils.cp(spec.loaded_from.to_s, "#{meta}/spec")
 File.open("#{meta}/name", "w") do |f|
   f.write spec.name
 end
```
Would you mind following-up on this (e.g. opening PR to staging and/or consulting with ruby maintainers whether it's worth checking and keeping symlinks within the derivation output)?

It looks like the proper way of doing this would be to install the spec in the derivation's lib/ruby/gems/$version/specifications dir and linking to that, so a simple copy might not be appropriate and vagrant might need to install the spec properly like other gems; I don't know... and there's only so much time I'm willing to give for a package I don't use :grin: 

Thanks!
