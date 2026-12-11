From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-compute-runtime{,-legacy1}: don't link with ld.gold
Date: Fri, 11 Dec 2026 09:18:39 +0000
Message-ID: <600578.r6296086790@nixpkgs.nixlore.dev>
In-Reply-To: <600578@nixpkgs.nixlore.dev>
References: <600578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600578#pullrequestreview-6296086790
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

Regarding intel-compute-runtime and intel-compute-runtime-legacy1, I also compared the outputs before and after the PR. All traces of gold are gone from every ELF. The installed files, NEEDED entries, SONAMEs, and exported symbols are unchanged. The only symbols removed from .dynsym are LOCAL TLS symbols. The size of ocloc has doubled, but this is due to a difference in segment layout from ld.bfd's `-z separate-code`.

On B70, I ran clinfo and the llama-bench of llama-cpp-sycl with the drivers before and after the PR, and there was no significant difference in the results. I have not run legacy1 because I don't have a corresponding GPU.

Reviewed-by: recutita <recutita@users.noreply.github.com>
