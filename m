From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-client: init at 26.7.0
Date: Wed, 12 Aug 2026 19:05:47 +0000
Message-ID: <506686.c5271476810@nixpkgs.nixlore.dev>
In-Reply-To: <506686@nixpkgs.nixlore.dev>
References: <506686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506686#issuecomment-5271476810
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also change the platforms to avoid signalling support for i686-linux. (please refer to the suggestion)

And i found one more thing just now, you need to call `makeShellWrapper` instead of `makeWrapper`, and put `makeWrapper` in the native build inputs. problem is that currently you get the makeWrapper from the server package's native build inputs and there it is makeBinaryWrapper which does not support shell substitutions. So the ozone argument will not be resolved correctly right now.

Looks good to me otherwise, If those are fixed I'm happy to merge.
