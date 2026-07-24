From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtkwave: strcpy bounds checking failure
Date: Fri, 24 Jul 2026 03:53:11 +0000
Message-ID: <544994.c5065967251@nixpkgs.nixlore.dev>
In-Reply-To: <544994@nixpkgs.nixlore.dev>
References: <544994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544994#issuecomment-5065967251
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After investigation, it might be a bug (or design flaw) in Judy that does not work with `_FORTIFY_SOURCE`: https://salsa.debian.org/debian/judy/-/blob/master/src/JudySL/JudySL.c?ref_type=heads#L245. To workaround this, either we patch the code, or we have to disable fortify.
