From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: octavePackages.audio: doesn't work when used in `octave.withPackages`
Date: Wed, 04 Mar 2026 16:41:16 +0000
Message-ID: <495990.c3998735851@nixpkgs.nixlore.dev>
In-Reply-To: <495990@nixpkgs.nixlore.dev>
References: <495990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495990#issuecomment-3998735851
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@WiredMic I figured out the issue. Check out #496611. I think it was because we switched from a release tarball to the upstream sources and a configure script was not generated, which prevents the rest of the build system from doing anything to actually compile the C++ sources in the package. I don't know why this is a silent failure.
