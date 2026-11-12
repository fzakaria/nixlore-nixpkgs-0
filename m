From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voiceio: init at 1.18.2
Date: Thu, 12 Nov 2026 22:12:35 +0000
Message-ID: <586055.rc4557016727@nixpkgs.nixlore.dev>
In-Reply-To: <586055.patch.c199a00ff92b@nixpkgs.nixlore.dev>
References: <586055@nixpkgs.nixlore.dev> <586055.patch.c199a00ff92b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586055#discussion_r4557016727
X-GitHub-Login: Pandapip1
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

If upstream provides a mechanism to do so, consider including those weights as separate derivations that are passed to the program (for reproducibility).
