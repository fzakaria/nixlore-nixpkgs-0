From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.ibis-framework: fix build
Date: Wed, 21 Jan 2026 19:27:02 +0000
Message-ID: <482301.c3780759801@nixpkgs.nixlore.dev>
In-Reply-To: <482301@nixpkgs.nixlore.dev>
References: <482301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482301#issuecomment-3780759801
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are the Hydra failures I could find: 
1. https://hydra.nixos.org/build/319404114 -- `FAILED ibis/formats/tests/test_numpy.py::test_timestamp_to_numpy`
2. https://hydra.nixos.org/build/319404113 -- `FAILED ibis/expr/datatypes/tests/test_core.py::test_timestamp_with_scale[America/New_York-8] - ExceptionGroup: multiple unraisable exception warnings`
3. https://hydra.nixos.org/build/319404112 -- `FAILED ibis/common/tests/test_egraph.py::test_math_associate_adds - ExceptionGroup: multiple unraisable exception warnings - ExceptionGroup: multiple unraisable exception warnings`

Since they're all a case of warnings being turned into errors, instead of adding two new test exclusions, I'd ignore `PytestUnraisableExceptionWarning` by adding a line to `pytestFlags`: `"-Wignore::PytestUnraisableExceptionWarning"`.

And thank you for spotting this!
