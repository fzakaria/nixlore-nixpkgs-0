From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: provide default plugins per Maven version to buildMavenPackage
Date: Thu, 04 Jun 2026 06:26:31 +0000
Message-ID: <527061.rc3353953199@nixpkgs.nixlore.dev>
In-Reply-To: <527061.patch.611036ab363e@nixpkgs.nixlore.dev>
References: <527061@nixpkgs.nixlore.dev> <527061.patch.611036ab363e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527061#discussion_r3353953199
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
> @@ -145,13 +145,21 @@ maven.buildMavenPackage {
> [...]
> +
> +```nix
> +maven.buildMavenPackage {
> +  useDefaultMavenPlugins = false;
> +}
> +```
> +
> +Explicitly pinning plugin versions in your (parent) POM is still good practice, because it makes the build self-contained and independent of the packaged Maven version. You can enforce that every plugin has an explicit version by adding the following plugin to your (parent) POM:

If you opt out of `useDefaultMavenPlugins` and do not explicitly pin your plugin versions, your package will require extra manual effort when upgrading Maven. In the future we may mark such packages as broken.
