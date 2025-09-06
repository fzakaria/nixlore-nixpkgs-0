From: "attipaci" <attipaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supernovas: init at 1.5.0
Date: Sat, 06 Sep 2025 18:26:36 +0000
Message-ID: <437400.c3262930452@nixpkgs.nixlore.dev>
In-Reply-To: <437400@nixpkgs.nixlore.dev>
References: <437400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437400#issuecomment-3262930452
X-GitHub-Login: attipaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Iamanaws,

I've tweaked @kiranshila's CMake configuration quite a bit, partly because it did not play well with Fedora and Ubuntu packaging requirements. For example, those Linux distros don't want to have and `RPATH` set for the shared libs during build, and they want to control what `CFLAGS` are used for the build. Hence the new CMake config does not set RPATH, and `CMAKE_BUILD_TYPE` no longer defaults to `Release`, and it sticks to the built-in default compiler options when build type is set. I have also expanded it to support more complete builds for the library, including HTML documentation, and regression testing. 

All of the above has been merged to the `main` branch, and will also be available starting with the next release candidate (sometime next week).

SuperNOVAS is currently packaged both as an RPM (Fedora 41+, EPEL10) and for Debian. Those two Linux packages try to provide the same package structure and same install locations, except for the bits where the two distros differ on requirements (e.g. in naming conventions or install locations). I think it would be a good idea if NixOS followed the same template too, as much as possible...

There are some ways though that NixOS could deviate from the Debian and RPM packaging scheme:

 - There is no need to provide the `supernovas-solsys1` or `supernovas-solsys2` subpackages. These are only for supporting legacy NOVAS C applications. Those few who might need it, probably want to custom compile SuperNOVAS anyway, so there is little use for providing these in packaged forms.
 - There is no need to provide the `supernovas-cio-data`. It is another legacy feature that is obsoleted going forward.

I'm planning to obsolete the above subpackages in Debian and Fedora/EPEL also. Let me know if you need more info on building and packaging SuperNOVAS.
