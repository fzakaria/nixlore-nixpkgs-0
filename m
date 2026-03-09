From: "sebschmi" <sebschmi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.numpy: SIGILL without SSE4.2
Date: Mon, 09 Mar 2026 04:45:42 +0000
Message-ID: <496822.c4021069683@nixpkgs.nixlore.dev>
In-Reply-To: <496822@nixpkgs.nixlore.dev>
References: <496822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496822#issuecomment-4021069683
X-GitHub-Login: sebschmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you distribute default numpy in NixOS, then the problem is that numpy nowadays assumes SSE4.2, while my machine only has SSE4a. 

It would be great to use numpy without any assumed CPU features instead, or build it according to the existing CPU features if a certain baseline is not met:

https://numpy.org/devdocs//building/cpu_simd.html
