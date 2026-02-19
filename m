From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextflow: 24.08.0-edge -> 25.10.2
Date: Thu, 19 Feb 2026 05:33:35 +0000
Message-ID: <479574.c3924786010@nixpkgs.nixlore.dev>
In-Reply-To: <479574@nixpkgs.nixlore.dev>
References: <479574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479574#issuecomment-3924786010
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding upstream, [nextflow-io/nextflow#5696](https://github.com/nextflow-io/nextflow/pull/5696) is still draft after 1+ year. once it lands, we drop all of these patches entirely. Until then, i think extending the current revert approach is the safer path for nixpkgs.

IMHO, this PR will make it worse for us (I had mentioned this to [upstream](https://github.com/nextflow-io/nextflow/pull/5696#issuecomment-2607740437)) but as you've seen, there hasn't been any work done. The idea was to be able to provide a [custom shell path](https://github.com/nextflow-io/nextflow/pull/5696#discussion_r1925383672) _in the nextflow config_. But this would be horrible: You would need to change this whenever you change `docker.enable` or `trace.enable` in a NixOS setup because these are different shells.

If this ever gets merged, we'll continue to patch I think.
