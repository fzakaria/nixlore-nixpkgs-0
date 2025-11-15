From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.manim: don't override av
Date: Sat, 15 Nov 2025 02:09:55 +0000
Message-ID: <461602.c3535408870@nixpkgs.nixlore.dev>
In-Reply-To: <461602@nixpkgs.nixlore.dev>
References: <461602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461602#issuecomment-3535408870
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Overriding Python packages isn't allowed within python3Packages.
> 
> Since we have detection for that it is no longer as fatal as before but it should be avoided unless really necessary.

Overridden/versioned Python packages may only be used in `build-system` or `nativeCheckInputs`.
For all other needs the package can be marked broken as in b2ee4b62745b0b85fa5708b5429fa419b48eb101 and the override can happen in a top-level attribute as in cd3e1beac58da637c28b3f134714670827fe153b.
