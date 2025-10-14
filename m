From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.json-repair: 0.51.0 -> 0.52.0; json-repair: init at 0.52.0
Date: Tue, 14 Oct 2025 08:12:03 +0000
Message-ID: <451895.c3400614816@nixpkgs.nixlore.dev>
In-Reply-To: <451895@nixpkgs.nixlore.dev>
References: <451895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451895#issuecomment-3400614816
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update somehow broke `crewai`:
```
=================================== FAILURES ===================================
_________________ test_valid_action_parsing_with_curly_braces __________________
[gw26] linux -- Python 3.13.7 /nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python3.13

    def test_valid_action_parsing_with_curly_braces():
        text = "Thought: Let's find the temperature\nAction: search\nAction Input: {temperature in SF}"
        result = parser.parse(text)
        assert isinstance(result, AgentAction)
        assert result.tool == "search"
>       assert result.tool_input == "{temperature in SF}"
E       assert '["temperature in SF}"]' == '{temperature in SF}'
E
E         - {temperature in SF}
E         ? ^
E         + ["temperature in SF}"]
E         ? ^^                  ++

tests/agents/test_crew_agent_parser.py:45: AssertionError
______________________ test_safe_repair_json_unrepairable ______________________
[gw35] linux -- Python 3.13.7 /nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python3.13

    def test_safe_repair_json_unrepairable():
        invalid_json = "{invalid_json"
        result = parser._safe_repair_json(invalid_json)
>       assert result == invalid_json  # Should return the original if unrepairable
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       assert '["invalid_json"]' == '{invalid_json'
E
E         - {invalid_json
E         ? ^
E         + ["invalid_json"]
E         ? ^^            ++

tests/agents/test_crew_agent_parser.py:233: AssertionError
```
