From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uboot: add parallelization and makeFlags to configurePhase
Date: Wed, 16 Jul 2025 04:43:01 +0000
Message-ID: <425634.c3076718644@nixpkgs.nixlore.dev>
In-Reply-To: <425634@nixpkgs.nixlore.dev>
References: <425634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425634#issuecomment-3076718644
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The configure phase was not respecting ... the enableParallelBuilding setting.
> 
> Isn't the autoconf-generated `configure` always single-threaded?
> 
> 

No autoconf here for uboot. I think the main part of this PR is adding `$makeFlags`, which should allow for stuff like HOSTCC to be set by users and have that respected when kconfig is compiled, but building that stuff in parallel is just nice to have (even if the kconfig program is quick to compile anyways)
