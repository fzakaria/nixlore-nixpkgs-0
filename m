From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clementine, qjson, liblastfm: fix build failure with cmake 4
Date: Sun, 19 Oct 2025 07:05:24 +0000
Message-ID: <452435.rc2442796098@nixpkgs.nixlore.dev>
In-Reply-To: <452435.patch.e5cb53f64342@nixpkgs.nixlore.dev>
References: <452435@nixpkgs.nixlore.dev> <452435.patch.e5cb53f64342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452435#discussion_r2442796098
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/clementine/default.nix b/pkgs/applications/audio/clementine/default.nix
> @@ -112,6 +112,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        "cmake_minimum_required(VERSION 3.0.0)" \
> +        "cmake_minimum_required(VERSION 3.10)"
> +    substituteInPlace 3rdparty/libmygpo-qt5/CMakeLists.txt --replace-fail \
> +      "cmake_minimum_required( VERSION 3.0.0 FATAL_ERROR )" \
> +      "cmake_minimum_required(VERSION 3.10)"
> +    substituteInPlace CMakeLists.txt --replace-fail \
> +        "cmake_policy(SET CMP0053 OLD)" \
> +        ""

Damn! This is a lot... Kudos for going to these lengths. With multiple 3rd-party deps i did accept the cmake flag as a shortcut in the past, but this is certainly a way XD
