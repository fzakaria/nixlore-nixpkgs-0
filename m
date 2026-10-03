From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yoto-api: 4.4.1 -> 4.5.0
Date: Sat, 03 Oct 2026 21:21:49 +0000
Message-ID: <568857.c5973613038@nixpkgs.nixlore.dev>
In-Reply-To: <568857@nixpkgs.nixlore.dev>
References: <568857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568857#issuecomment-5973613038
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test with home-assistant is failing for `tests.home-assistant-components.yoto`.

This seems like outdated snapshot. Maybe just ignore the test in `pkgs/servers/home-assistant/tests.nix` (@dotlambda , @mweinelt)? Otherwise looks good.
```
yoto = [
  # [2026.9.4] Outdated snapshot
  "tests/components/yoto/test_sensor.py::test_all_entities"
];
```
Error:
```
tests/components/yoto/test_sensor.py:32:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

hass = <HomeAssistant RUNNING>
entity_registry = <homeassistant.helpers.entity_registry.EntityRegistry object at 0x7fffe4504dd0>
snapshot = SnapshotAssertion(name='snapshot', num_executions=3)
config_entry_id = '01J5TX5A0FF6G5V0QJX6HBC94T'

    async def snapshot_platform(
        hass: HomeAssistant,
        entity_registry: er.EntityRegistry,
        snapshot: SnapshotAssertion,
        config_entry_id: str,
    ) -> None:
        """Snapshot a platform."""
        entity_entries = er.async_entries_for_config_entry(entity_registry, config_entry_id)
        assert entity_entries
        assert len({entity_entry.domain for entity_entry in entity_entries}) == 1, (
            "Please limit the loaded platforms to 1 platform."
        )
        for entity_entry in entity_entries:
>           assert entity_entry == snapshot(name=f"{entity_entry.entity_id}-entry")
E           AssertionError: assert [+ received] == [- snapshot]
E             Snapshot 'test_all_entities[sensor.nursery_yoto_content_source-entry]' does not exist!
E             + EntityRegistryEn...
E
E             ...Full output truncated (42 lines hidden), use '-vv' to show
config_entry_id = '01J5TX5A0FF6G5V0QJX6HBC94T'
entity_entries = [RegistryEntry(entity_id='sensor.nursery_yoto_battery', unique_id='player-test_battery_level', platform='yoto', previo...=0, translation_key='day_mode', unit_of_measurement=None, compa
t_aliases=[], original_name_unprefixed=None, _cache={})]
entity_entry = RegistryEntry(entity_id='sensor.nursery_yoto_content_source', unique_id='player-test_card_insertion_state', platform='...tion_key='card_insertion_state', unit_of_measurement=None, compat
_aliases=[], original_name_unprefixed=None, _cache={})
entity_registry = <homeassistant.helpers.entity_registry.EntityRegistry object at 0x7fffe4504dd0>
hass       = <HomeAssistant RUNNING>
snapshot   = SnapshotAssertion(name='snapshot', num_executions=3)
state      = <state sensor.nursery_yoto_battery=75; state_class=measurement, unit_of_measurement=%, device_class=battery, friendly_name=Nursery Yoto Battery @ 2026-10-03T13:56:40.918022-07:00>

tests/common.py:1985: AssertionError
```
