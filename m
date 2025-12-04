From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: nvidia container runtime (--gpus all) broken on NixOS 25.11 and master
Date: Thu, 04 Dec 2025 13:15:43 +0000
Message-ID: <467809.c3612211955@nixpkgs.nixlore.dev>
In-Reply-To: <467809@nixpkgs.nixlore.dev>
References: <467809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467809#issuecomment-3612211955
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the new report @talyz. This helps a lot in keeping the conversation focused.

The nvidia-container-toolkit crash does not make it easy, I have to double check that it's not related to NixOS in any way, and report it upstream.

Can you try to set `hardware.nvidia.open = false;`? Does that change anything?

Can you set `hardware.nvidia-container-toolkit.enable = true;` and check if `docker run -it --rm --device=nvidia.com/gpu=all nvcr.io/nvidia/tensorflow:25.02-tf2-py3 nvidia-smi` works for you?

Lastly, I understand you are running rootful docker (`--gpus` only works in this mode), but just to rule out everything.
