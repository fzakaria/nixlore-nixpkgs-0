From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apps2samsung: init at 2.8.2
Date: Wed, 23 Sep 2026 11:46:55 +0000
Message-ID: <520288.c5794234585@nixpkgs.nixlore.dev>
In-Reply-To: <520288@nixpkgs.nixlore.dev>
References: <520288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520288#issuecomment-5794234585
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually if you want to get stuff reviewed you should put it in the NixOS Discourse (sort of a forum) or on their Matrix because otherwise it does get quite overlooked because of the massive amount of PRs. I know it has been opened quite a while but if you want to update it feel free to and if you need help let me know, then I will add it in the Discourse and it usually gets reviewed within a few days.

You can always update the PRs unless its been reviewed and almost ready for a merge because that would require another reviewer, so for now feel free to update it. No need for me to open a new PR and "steal your thunder", everyone needs to learn and the more contributors the better :)

Try doing something along these lines, then figure the rest out yourself (I think if you put this into your AI you will get there:

```nix
buildDotnetModule (finalAttrs: {
  pname = "apps2samsung";
  version = "2.8.0";

  src = fetchFromGitHub {
    owner = "Apps2Samsung";
    repo = "Apps2Samsung";
    tag = "v${finalAttrs.version}";
    hash = "sha256-LkeZbbicAW2apHbw1OO64BIJq7+Ju5NYQD3Gy2UPrXQ=";
  };

  dotnet-sdk = dotnetCorePackages.sdk_10_0;
  dotnet-runtime = dotnetCorePackages.runtime_10_0;
  projectFile = "Jellyfin2Samsung-CrossOS/Apps2Samsung.csproj";
  nugetDeps = ./deps.json;
  executables = [ "Apps2Samsung" ];
  dotnetFlags = [ "-p:PublishSingleFile=false" ];
  ```
  
Also I noticed you did an FHS part too, I am not entirely sure that is needed for this app, unless you had a reason to do it?
FHS is usually used for text editors such as VSCode which has extensions. When I tried it on mine I did not need FHS and it fully worked as I tried installing Litefin and it worked normally.
