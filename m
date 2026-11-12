From: "trvorth" <trvorth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voiceio: init at 1.18.2
Date: Thu, 12 Nov 2026 23:09:44 +0000
Message-ID: <586055.rc4557518351@nixpkgs.nixlore.dev>
In-Reply-To: <586055.rc4557016727@nixpkgs.nixlore.dev>
References: <586055@nixpkgs.nixlore.dev> <586055.rc4557016727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586055#discussion_r4557518351
X-GitHub-Login: trvorth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voiceio/package.nix b/pkgs/by-name/vo/voiceio/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +    description = "Offline voice dictation for Linux using faster-whisper";
> +    homepage = "https://github.com/Hugo0/voiceio";
> +    changelog = "https://github.com/Hugo0/voiceio/releases/tag/v${finalAttrs.version}";
> +    # Bundles the Silero VAD model (voiceio/models/silero_vad.onnx), which is
> +    # MIT licensed like the code. Whisper/Parakeet weights are not shipped;
> +    # they are downloaded at runtime under their own licenses (MIT /
> +    # CC-BY-4.0), see upstream docs/models.md.
> +    license = lib.licenses.mit;

Upstream does not provide a mechanism for this: the Whisper/Parakeet weights are fetched at runtime by `voiceio models use`/`download` from the sherpa-onnx / faster-whisper release URLs, pinned by sha256 (see upstream `docs/models.md`). There is no upstream packaging that would let them be turned into fixed-output derivations, and the licence note already records that they are not shipped. Adding them would mean pinning several hundred MB of weights and re-reviewing MIT / CC-BY-4.0 in nixpkgs, which I think is out of proportion for an init; happy to do it as a follow-up if a maintainer wants it.
