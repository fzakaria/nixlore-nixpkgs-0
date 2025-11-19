From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibrePlugins.epubmerge: init at 3.2.0
Date: Wed, 19 Nov 2025 12:08:21 +0000
Message-ID: <435104.c3552341592@nixpkgs.nixlore.dev>
In-Reply-To: <435104@nixpkgs.nixlore.dev>
References: <435104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435104#issuecomment-3552341592
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah I meant that. I don't know if that's the best practice, but I think given that each package is supposed to be equal to one plugin (i.e one zip file) we could just place the output directly at $out, since there's no reason to create a directory just for a single file.

In this instance I would probably encourage the other way: have a canonical file hierarchy and store zip files with different names. This will allow us to use e.g: `symlinkJoin` to create an environment with multiple plugins without too much hassle.
