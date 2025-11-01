From: "Janrupf" <Janrupf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: relax disallowedRequisites to disallowedReferences to fix cuda build
Date: Sat, 01 Nov 2025 02:07:42 +0000
Message-ID: <457391.c3475445387@nixpkgs.nixlore.dev>
In-Reply-To: <457391@nixpkgs.nixlore.dev>
References: <457391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457391#issuecomment-3475445387
X-GitHub-Login: Janrupf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand correctly this happens because `cuda_nvcc` has the stdenv in its propagated build inputs:

https://github.com/NixOS/nixpkgs/blob/a4c85a90eb7864e01fe46ffc6dbeb23a970c8fc3/pkgs/development/cuda-modules/packages/cuda_nvcc.nix#L24-L25

But I don't know how this propagates through onnxruntime
