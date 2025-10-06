From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alpaca: 6.1.7 -> 8.1.1
Date: Mon, 06 Oct 2025 09:43:53 +0000
Message-ID: <447776.c3370753691@nixpkgs.nixlore.dev>
In-Reply-To: <447776@nixpkgs.nixlore.dev>
References: <447776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447776#issuecomment-3370753691
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing to note about TTS, we did face an issue where the text to speech audio was "cutting" off during playback and haven't been able to find the culprit yet (which is not a problem with the official flatpak).

I believe I've narrowed down the audio cutting out issue.

It seems to be caused by the default behavior of wireplumber on NixOS - sinks are automatically suspended when idle, so when Text to Speech dictation starts, wireplumber has to awaken the sink, which causes the audio to play, then cut off for a brief period, then continue playing.
I could confirm the same, call it "delayed playback", issue by also simply adjusting my laptop's volume via the default keyboard shortcut and listening to the audio-change pop sound - it would play, cut off, then continue playing as long as the sink remains active.

I managed to fix the delayed playback issue by disabling wireplumber's auto-suspend behavior in my nix config via the following:
```
  services.pipewire.wireplumber.extraConfig = {
    "disable-suspension" = {
      "monitor.alsa.rules" = [
        {
          matches = [
            {
              # Matches all sinks
              "node.name" = "~alsa_output.*";
            }
          ];
          actions = {
            update-props = {
              "session.suspend-timeout-seconds" = 0;
            };
          };
        }
      ];
    };
  };
```
Credit: Arch wiki article on pipewire https://wiki.archlinux.org/title/PipeWire#Noticeable_audio_delay_or_audible_pop/crack_when_starting_playback

Edit:
Similar solution is also already listed in the NixOS wiki:
https://wiki.nixos.org/wiki/PipeWire#Sound_pops_a_few_seconds_after_playback_stops_OR_audio_takes_a_long_time_to_start_playing_after_a_couple_of_seconds
