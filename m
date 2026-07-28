From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Piper TTS: add voice packaging, NixOS modules, and HTTP server support
Date: Tue, 28 Jul 2026 19:59:46 +0000
Message-ID: <546341.c5109039091@nixpkgs.nixlore.dev>
In-Reply-To: <546341@nixpkgs.nixlore.dev>
References: <546341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546341#issuecomment-5109039091
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes you are correct. 11,555 is a lot of lines. 
However most of them comes from packaging every piper-tts voice.
I used the [voices.json](https://huggingface.co/rhasspy/piper-voices/blob/main/voices.json) from the upstreams voices repo as the source of truth. 
Then I stored the file hashes form all of the voices in `file-hashes.json`.
These two files together are 7,782 and 2,042, respectively.

If packageing the piper voices to much. then I still think that [piper-tts: add binaries for the different entry points](https://github.com/NixOS/nixpkgs/pull/546341/changes/8611a94f68ca61f338fea0bc4a720c03998e33c8) and [piper-tts: add withFfplay to play synthesized audio directly](https://github.com/NixOS/nixpkgs/pull/546341/changes/b08e0b8dcc3b942477f1067fe11600a1886e3bcc) are worth while changes.

The first because other wise there is no easy way to get to train, http server, or alignment.
Because they all must be run with `python3 -m piper-tts.train`. 

The second because it is an optional dependency, that piper itself writes in a warning message.
```
❯ echo "hello World" | piper -m en_US-amy-low --data-dir /home/rasmus/Downloads/models
WARNING:__main__:Audio playback is not available (ffplay). Writing audio to output.wav.
```
