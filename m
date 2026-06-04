From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: provide default plugins per Maven version to buildMavenPackage
Date: Thu, 04 Jun 2026 06:42:04 +0000
Message-ID: <527061.rc3354021055@nixpkgs.nixlore.dev>
In-Reply-To: <527061.patch.611036ab363e@nixpkgs.nixlore.dev>
References: <527061@nixpkgs.nixlore.dev> <527061.patch.611036ab363e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527061#discussion_r3354021055
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
> @@ -145,13 +145,21 @@ maven.buildMavenPackage {
>  
>  ### Stable Maven plugins {#stable-maven-plugins}
>  
> -Maven defines default versions for its core plugins, e.g. `maven-compiler-plugin`. If your project does not override these versions, an upgrade of Maven will change the version of the used plugins, and therefore the derivation and hash.
> +Maven binds default versions for its core plugins (e.g. `maven-compiler-plugin`, `maven-resources-plugin`) for projects that do not pin these versions themselves. These defaults are baked into each Maven release, so they change whenever Maven is upgraded.
>  
> -When `maven` is upgraded, `mvnHash` for the derivation must be updated as well: otherwise, the project will be built on the derivation of old plugins, and fail because the requested plugins are missing.

> When `maven` is upgraded, `mvnHash` for the derivation must be updated as well.

There is no discussion elsewhere of updating `mvnHash` when dependencies change. I think we should add that , especially if we remove this sentence.
