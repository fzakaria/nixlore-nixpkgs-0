From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monado: Allow multiarch builds to work
Date: Sat, 10 Oct 2026 14:59:02 +0000
Message-ID: <473267.c6098817321@nixpkgs.nixlore.dev>
In-Reply-To: <473267@nixpkgs.nixlore.dev>
References: <473267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473267#issuecomment-6098817321
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After many pushes (I am sorry to everyone's inbox) I think this is in a good state now.

I chatted a bit with Monado maintainers/contributors and we found out that the CMake tooling is building all detected drivers even for our case where we only want the service client. I assume this is going to get fixed by the next release of Monado. In the meantime, our build here is going to also build some drivers but it will not link them to the final binary.

I have also added `monadoLib` as another top-level attribute to provide first-class access to this new build mode.

To remain within the scope of this PR, I have opted not to take care of these unneeded driver builds here.

In general, we should probably have different build input sets for different use cases. Some of the deps are always needed while some are only relevant for drivers and some are only relevant for certain outputs. Based on the selected features we can definitely reduce the build closure significantly.
