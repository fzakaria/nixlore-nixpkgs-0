From: "lemming104" <lemming104@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helion: init at 1.1.0.0
Date: Sat, 03 Oct 2026 00:26:11 +0000
Message-ID: <554503.c5963599768@nixpkgs.nixlore.dev>
In-Reply-To: <554503@nixpkgs.nixlore.dev>
References: <554503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554503#issuecomment-5963599768
X-GitHub-Login: lemming104
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our MacOS release binaries will likewise either be a self-contained, trimmed single-file .NET executable with a directory full of loose .dylib files (currently built from Homebrew as part of the CI/CD pipe for some of the packages we use to contain our binary dependencies), or as an AOT executable with everything statically linked in except for platform-level dependencies that are guaranteed to be present (Quartz, CoreAudio, etc.).  The directory layout within the `.zip` will be similar to our existing release artifacts.

Our prerequisites and build recommendations are documented [here](<https://github.com/Helion-Engine/Helion/blob/dev/INSTALL.adoc>) and the actual CI job that builds our releases is [here](<https://github.com/Helion-Engine/Helion/blob/0770802c175e4e8d12325e7af1c261577c64eef9/.github/workflows/Release.yml#L47-L53>).  The parameters passed to `dotnet publish` basically just set our preferred flags for either AOT or Self-Contained builds.  Note that we publish to `RepoRoot/Publish`, not a subdirectory of `Client`.
