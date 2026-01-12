From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corretto25: init at 25.0.1.9.1
Date: Mon, 12 Jan 2026 10:58:34 +0000
Message-ID: <472392.rc2681765811@nixpkgs.nixlore.dev>
In-Reply-To: <472392.rc2676003682@nixpkgs.nixlore.dev>
References: <472392@nixpkgs.nixlore.dev> <472392.rc2676003682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472392#discussion_r2681765811
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/corretto/25.nix b/pkgs/development/compilers/corretto/25.nix
> @@ -0,0 +1,41 @@
> +{
> +  fetchFromGitHub,
> +  gradle_8,

@FliegendeWurst Thank you for looking into this so thoroughly. I am sure it worked previously but I can indeed reproduce this locally now. I wonder what happened in the meantime.

Anyways, indeed only [gradle9](https://docs.gradle.org/current/userguide/compatibility.html#java_runtime) supports java25. I have tried to use `gradle_9` but run into various problems (Gradle9 seems to be more strict and ans backwards-imcompatible changes it seems). Corretto25 is expected to be build by [Gradle 8](https://github.com/corretto/corretto-25/pull/6). I did apply some workarounds and at least it compiles for me right now. I'll have to clean up the mess and check that it actually works. I will update you once this is done.
