From: "v3rm1n0" <v3rm1n0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sable-desktop: init at 1.21
Date: Thu, 27 Aug 2026 12:10:46 +0000
Message-ID: <548099.c5438892105@nixpkgs.nixlore.dev>
In-Reply-To: <548099@nixpkgs.nixlore.dev>
References: <548099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548099#issuecomment-5438892105
X-GitHub-Login: v3rm1n0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @v3rm1n0 It would be great if you could retest it now, as I only have an AMD gpu :)

Its working now, thanks for the quick fix
> Also do you have provide more detailed reproduction instructions for the unmute bug? It never happened for me.

As for the this. Get in a Call -> Try Mute/Unmute (should work fine) -> Microphone selector in the App -> select the same one -> Try Mute/Unmute; this is where it breaks for me. Logs:
```
[153372:26:0827/140327.820881:ERROR:third_party/webrtc/pc/sdp_offer_answer.cc:575] A BUNDLE group contains a codec collision between {payload_type: 111, codec: {mime_type: audio/opus, clock_rate: 48000, num_channels: 2, parameters: {minptime: 10, usedtx: 1, useinbandfec: 1}}} and {payload_type: 111, codec: {mime_type: audio/opus, clock_rate: 48000, num_channels: 2, parameters: {minptime: 10, useinbandfec: 1}}}. All codecs must share the same type, encoding name, clock rate and parameters. (INVALID_PARAMETER)
[153372:26:0827/140327.821037:ERROR:third_party/webrtc/pc/sdp_offer_answer.cc:4170] Bundled payload type collision: A BUNDLE group contains a codec collision between {payload_type: 111, codec: {mime_type: audio/opus, clock_rate: 48000, num_channels: 2, parameters: {minptime: 10, usedtx: 1, useinbandfec: 1}}} and {payload_type: 111, codec: {mime_type: audio/opus, clock_rate: 48000, num_channels: 2, parameters: {minptime: 10, useinbandfec: 1}}}. All codecs must share the same type, encoding name, clock rate and parameters.
[153372:26:0827/140327.821482:ERROR:third_party/webrtc/pc/sdp_offer_answer.cc:5511] Warning: Inconsistent congestion control feedback types, ignoring all.
```
This appears to be an upstream issue tho i guess https://github.com/SableClient/Sable/issues/1480#issuecomment-5330200088
