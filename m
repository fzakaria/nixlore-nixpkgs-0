From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: show warning and continue on self import
Date: Fri, 01 Sep 2023 16:59:24 +0000
Message-ID: <252806.c1703063251@nixpkgs.nixlore.dev>
In-Reply-To: <252806@nixpkgs.nixlore.dev>
References: <252806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252806#issuecomment-1703063251
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah right, I didn't check that.

I agree that self imports do not make much sense, but I think the goal here is rather to give a clear indication of what's going wrong instead of a generic error message, to help in understanding the error.

I can check for the performance difference. I'd expect my version to do slightly better because it avoids needing to repeatedly search through lists to detect duplicates, I'd expect attr set lookups to be more efficient, but it might not be the case when the lists are typically pretty small.

I can try to do a comparison in the next days.
