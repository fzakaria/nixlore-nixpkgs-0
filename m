From: "DroidCoil" <DroidCoil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Build Failures with CMake 4
Date: Sun, 04 Jan 2026 20:51:34 +0000
Message-ID: <445447.c3708415606@nixpkgs.nixlore.dev>
In-Reply-To: <445447@nixpkgs.nixlore.dev>
References: <445447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3708415606
X-GitHub-Login: DroidCoil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient using dwarf-fortress-full uses a newer version of dfhack. as where dwarf-fortress_0_47_05 uses the older version. 

This might need to go into a separate issue. I'll try to explain this from a dwarf fortress side to hopefully give better context to see what steps would like to be taken. I do enjoy having dwarf fortress's older version in the repo. but I do understand maintenance with this new change might make it difficult.

The dwarf fortress wrapper allows for the use of older version of dwarf fortress. Currently the version is 53.06, the above issue is for the 47.05 version.

Main reason for having this feature is many things can be removed or changes between versions and people have a preferred version. The current new version has removed older keybindings people have used for years with no current ETA for them being readded.

I tested and attempted to patch this last night. But even after getting the cmake files patched the build is failing due to cmake errors. So this might be a bigger project, Also seeing as there is currently many versions in the wrapper, and there is about 10 places cmake needs to be updated, that could lead to even more cmake errors. Unsure if this is really something to be handled in this issue.

Here is a path to the error:

NIXPKGS_ALLOW_UNFREE=1 nix-build -E '(import ./. { }).dwarf-fortress-packages.dwarf-fortress_0_47_05.override {
  enableDFHack = true;
  enableTWBT = true;
  enableSoundSense = true;
  enableStoneSense = true;
}'
