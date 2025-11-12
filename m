From: "vkryachko" <vkryachko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecracker: fix firecracker static build.
Date: Wed, 12 Nov 2025 14:35:18 +0000
Message-ID: <460374.c3522268996@nixpkgs.nixlore.dev>
In-Reply-To: <460374@nixpkgs.nixlore.dev>
References: <460374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460374#issuecomment-3522268996
X-GitHub-Login: vkryachko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acid-bong Finally figured out the problem and the PR now builds successfully.

Apparently firecracker upstream is always built and developed inside a docker container which has libseccomp.a at a hardcoded location at /usr/local/lib, so one of its build.rs scripts is hardcoded to that location as well. Patching that up, solved the problem
