From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Thu, 10 Dec 2026 14:49:49 +0000
Message-ID: <550095.c7589943651@nixpkgs.nixlore.dev>
In-Reply-To: <550095@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#issuecomment-7589943651
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 
I did a rough implementation in https://github.com/knightfemale/nixpkgs/commit/b3497e21a0cf5779b99df3bdcafbe75133009773

It uses one shared `comfyui-extra-paths` store tree and passes it through `--extra-model-paths-config`, exposing both `models/...` and `custom_nodes/...` under the same base path.

I tested it end-to-end on a running ComfyUI instance: the generated YAML is loaded correctly, declarative models show up in the loader, and Crystools is discovered and appears in `/object_info` with its Python dependencies available.

It is still rough and not cleaned up/split yet. If this direction looks reasonable, I can polish it into a proper PR.
