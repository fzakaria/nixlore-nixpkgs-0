From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fooyin: 0.9.2 -> 0.11.1
Date: Sun, 29 Mar 2026 11:28:20 +0000
Message-ID: <504583.r4026647955@nixpkgs.nixlore.dev>
In-Reply-To: <504583@nixpkgs.nixlore.dev>
References: <504583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504583#pullrequestreview-4026647955
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the contribution. A couple of notes:

- A couple of resamplers were [added](https://github.com/fooyin/fooyin/blob/master/BUILD.md), please add these to the inputs and buildInputs: `soundtouch` and `soxr`
- The `libvgm` plugin [was moved](https://github.com/fooyin/fooyin/issues/750#issuecomment-4064184045) to a [separate repo](https://github.com/fooyin/fooyin-plugin-libvgm), so it's not being built in this derivation as it is now. I'm not sure how best to approach this. It would probably need to be a separate derivation and included in the closure here. There are other 3rd party plugins [ [1](https://github.com/kode54/fooyin-kode54-plugins) [2](https://github.com/Vo1dTear/fooyin-plugin-msuinput) ] that I'd like to get packaged too, but hoping to get some feedback or ideas on how to best do it with respect to maintenance.
