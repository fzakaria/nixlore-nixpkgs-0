From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] home-assistant: 2026.3.4 -> 2026.4.0
Date: Wed, 01 Apr 2026 17:10:10 +0000
Message-ID: <504899.c4171621963@nixpkgs.nixlore.dev>
In-Reply-To: <504899@nixpkgs.nixlore.dev>
References: <504899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504899#issuecomment-4171621963
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

home-assistant.tests.components.sonos fails for me
```
homeassistant-test-sonos> ________________________ test_zgs_event_group_speakers _________________________
homeassistant-test-sonos>
homeassistant-test-sonos> hass = <HomeAssistant RUNNING>
homeassistant-test-sonos> sonos_setup_two_speakers = [<MockSoCo spec='SoCo' id='140736595696944'>, <MockSoCo spec='SoCo' id='140736596255680'>]
homeassistant-test-sonos>
homeassistant-test-sonos>     async def test_zgs_event_group_speakers(
homeassistant-test-sonos>         hass: HomeAssistant, sonos_setup_two_speakers: list[MockSoCo]
homeassistant-test-sonos>     ) -> None:
homeassistant-test-sonos>         """Tests grouping and ungrouping two speakers."""
homeassistant-test-sonos>         # When Sonos speakers are grouped; one of the speakers is the coordinator and is in charge
homeassistant-test-sonos>         # of playback across both speakers. Hence, service calls to play or pause on media_players
homeassistant-test-sonos>         # that are part of the group are routed to the coordinator.
homeassistant-test-sonos>         soco_lr = sonos_setup_two_speakers[0]
homeassistant-test-sonos>         soco_br = sonos_setup_two_speakers[1]
homeassistant-test-sonos>
homeassistant-test-sonos>         # Test 1 - Initial state - speakers are not grouped
homeassistant-test-sonos>         state = hass.states.get("media_player.living_room")
homeassistant-test-sonos> >       assert state.attributes["group_members"] == ["media_player.living_room"]
homeassistant-test-sonos> E       AssertionError: assert [None] == ['media_player.living_room']
homeassistant-test-sonos> E
homeassistant-test-sonos> E         At index 0 diff: None != 'media_player.living_room'
homeassistant-test-sonos> E         Use -v to get more diff
homeassistant-test-sonos>
homeassistant-test-sonos> hass       = <HomeAssistant RUNNING>
homeassistant-test-sonos> soco_br    = <MockSoCo spec='SoCo' id='140736596255680'>
homeassistant-test-sonos> soco_lr    = <MockSoCo spec='SoCo' id='140736595696944'>
homeassistant-test-sonos> sonos_setup_two_speakers = [<MockSoCo spec='SoCo' id='140736595696944'>, <MockSoCo spec='SoCo' id='140736596255680'>]
homeassistant-test-sonos> state      = <state media_player.living_room=idle; group_members=[None], volume_level=0.19, is_volume_muted=False, media_content_ty...at=off, device_class=speaker, friendly_name=Living Room, supported_features=4127295 @ 2026-04-01T10:09:22.818553-07:00>
homeassistant-test-sonos>
homeassistant-test-sonos> tests/components/sonos/test_speaker.py:116: AssertionError
```
