From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] which: fix musl build
Date: Mon, 19 Jan 2026 20:50:41 +0000
Message-ID: <481556.c3770083912@nixpkgs.nixlore.dev>
In-Reply-To: <481556@nixpkgs.nixlore.dev>
References: <481556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481556#issuecomment-3770083912
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that the staging -> master merges are still a manual process tells me it's doing more than just batching rebuilds for cache purposes. otherwise, we could just have a job that grabs the latest staging commit, spends a week building that, then merges the changes up through that commit into master, then repeats. we have jobs to automate merging in the opposite direction, for example. we also have jobs to bump `nixpkgs-unstable` downstream of `master` as caches are populated. we don't have this for `staging` & i think that's both the cause of a lot of pain around it and a symptom that it's not actually the best structure for batching rebuilds.
