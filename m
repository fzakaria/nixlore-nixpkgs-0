From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: octavePackages.video: octave video package does not install __cap_ffmpeg_wrapper__.oct
Date: Wed, 05 Nov 2025 05:31:16 +0000
Message-ID: <457177.c3489446066@nixpkgs.nixlore.dev>
In-Reply-To: <457177@nixpkgs.nixlore.dev>
References: <457177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457177#issuecomment-3489446066
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ethorsoe I have put together a fix in #458729. I did a test with the built-in tests and everything passes the built-in tests. Please let me know if something is still broken.

```
$ nix-shell -I "nixpkgs=$(pwd)" -p 'octaveFull.withPackages (p: [ p.video ])' --command "octave-cli --eval 'pkg test video'"

Testing functions in package 'video':

Integrated test scripts:

                                                                                  [ CPU    /  CLOCK ]
  ...0-env/share/octave/octave_packages/video-2.1.3/VideoReader.m  pass    1/1    [ 0.015s /  0.015s]
  ...0-env/share/octave/octave_packages/video-2.1.3/VideoWriter.m INFO: median(relative error) = 0.00%
INFO: size = 14408.6 kB
INFO: median(relative error) = 0.68%
INFO: size = 69.234 kB
INFO: median(relative error) = 0.62%
INFO: size = 12.456 kB
INFO: median(relative error) = 0.72%
INFO: size = 11.751 kB
INFO: median(relative error) = 0.72%
INFO: size = 11.71 kB
ERROR: Can't guess output format from filename '/tmp/nix-shell-104380-0/comma_not_dot,mp4' (cap_ffmpeg_impl_ov.hpp:2175)
 pass    6/6    [ 2.709s /  2.152s]

Fixed test scripts:

                                                        total time (CPU / CLOCK)  [   2.8s /    2.2s]
Summary:

  PASS                                7
  FAIL                                0

See the file /home/karljoad/Repos/nixpkgs/fntests.log for additional details.

3 (of 5) .m files have no tests.

Please help improve Octave by contributing tests for these files
(see the list in the file /home/karljoad/Repos/nixpkgs/fntests.log).
```
