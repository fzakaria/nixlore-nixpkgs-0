From: "Dettorer" <Dettorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: digital
Date: Sat, 24 Jan 2026 22:03:03 +0000
Message-ID: <481479.c3795619039@nixpkgs.nixlore.dev>
In-Reply-To: <481479@nixpkgs.nixlore.dev>
References: <481479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481479#issuecomment-3795619039
X-GitHub-Login: Dettorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you. This sounds like it's related to https://github.com/hneemann/Digital/issues/891. Could you try cloning https://github.com/hneemann/Digital directly and try running `mvn install` (you will need maven) inside? It should build `Digital.jar`, run the tests and "install" it in a `target` folder. The problem you see in the nix build is one of those install tests (testDocu) failing. If it fails when building outside of nix too, then it's an upstream problem, but I could try disabling the test for darwin builds, if the program works fine otherwise.

If you do see the same error when building manually, could you also try re-running maven with `mvn -e install` and paste show me the result?
