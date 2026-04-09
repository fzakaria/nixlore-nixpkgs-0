From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imnodes: unstable-2024-03-12 -> unstable-2025-06-25
Date: Thu, 09 Apr 2026 20:24:42 +0000
Message-ID: <505138.c4217263028@nixpkgs.nixlore.dev>
In-Reply-To: <505138@nixpkgs.nixlore.dev>
References: <505138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505138#issuecomment-4217263028
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the breakage that I let slip through the review. Next time I will tag you @SomeoneSerge for help to fix imgui. As discussed before, I don't think the current approach with vcpkg and imgui serves us well. We previously talked about decoupling both packages but I'm not exactly sure what was the preferred solution going forward.

 - imgui only use vcpkg for its source and patches the CMake config file it grabs from the source, we're prone to breakage when upgrading.
 - imgui don't actually use vcpkg itself for building, making the dependency somewhat arbitrary.

...but

 - On the other hand, simply fetching the file from git directly will prevent r-ryantm automatic upgrades.
 - Leaving imgui use an out of date package could lead to a diverging experience between nixpkgs and vcpkg.

Generally I'm the opinion that packages should be as vanilla as possible, but it seems commonplace for imgui to add a build system to it so I don't think my general opinion applies.
