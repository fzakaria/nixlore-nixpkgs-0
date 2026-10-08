From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mozc: replace UT merger and update dictionaries
Date: Thu, 08 Oct 2026 00:13:13 +0000
Message-ID: <570751.rc4213315068@nixpkgs.nixlore.dev>
In-Reply-To: <570751.rc4194742945@nixpkgs.nixlore.dev>
References: <570751@nixpkgs.nixlore.dev> <570751.rc4194742945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570751#discussion_r4213315068
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mozc/merge-dictionaries.py b/pkgs/by-name/mo/mozc/merge-dictionaries.py
> @@ -0,0 +1,140 @@
> +# SPDX-License-Identifier: Apache-2.0
> +# Adapted from merge-ut-dictionaries by UTUMI Hirosi
> +# https://github.com/utuhiro78/merge-ut-dictionaries/blob/main/src/merge/merge_dictionaries.py

Thanks for the review! I wasn't sure about the best way to package this, so I appreciate the feedback.

The upstream merge-ut-dictionaries script also handles downloading and preparing the input data, while in nixpkgs those inputs are already fetched and pinned separately. Because of that, I extracted the relatively small part of the upstream script that is needed to merge the dictionaries and adapted it to take the packaged sources as explicit inputs. Since the helper is still substantially derived from the upstream Apache-2.0 code, I included the license alongside it.

How would you recommend packaging this?
