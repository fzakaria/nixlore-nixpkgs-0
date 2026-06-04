From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Thu, 04 Jun 2026 19:25:54 +0000
Message-ID: <511524.c4625412077@nixpkgs.nixlore.dev>
In-Reply-To: <511524@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524#issuecomment-4625412077
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see the store optimization point now and am dropping the custom xz layer after benchmarking; the archive is just lgz-preprocessed output and Hydra handles transport compression natively. I erroneously thought Hydra would use multi-threaded xz and saw a large difference, but since it uses single-threaded with the default level (I believe) there is little benefit to manual extreme xz compression now that we have lgz.
