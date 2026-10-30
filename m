From: "arcenik" <arcenik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.14-posthog-7.71.0.drv
Date: Fri, 30 Oct 2026 16:25:46 +0000
Message-ID: <581042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581042
X-GitHub-Login: arcenik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Add **open-webui** and ```nixos-rebuild switch --upgrade-all```

```
error: Cannot build '/nix/store/02zpzb4bcciz42bjr06chr5wb38z1dhr-python3.14-posthog-7.71.0.drv'.
       Reason: builder failed with exit code 1.
error: Cannot build '/nix/store/1r43gf8yi56513az5k5ss9f3g68x1hz5-python3.14-chromadb-1.5.9.drv'.
error: Cannot build '/nix/store/pdrpqi59lhyk3jzxy9yiz5ifl71hfpnq-open-webui-0.12.3.drv'.
error: Cannot build '/nix/store/hqmvqxfhfc7ihxqjgj9cy7s0h3k86p83-unit-open-webui.service.drv'.
error: Cannot build '/nix/store/f9ij9lqmg9bvpzv7bxc839igm22v2kjd-system-units.drv'.
error: Cannot build '/nix/store/fsl4ljjmsgprkvl9rcbf7j5zl72nzzrj-etc.drv'.
error: Cannot build '/nix/store/w1j65084y24mfdiayc6mxdx9xkpkf9ma-nixos-system-myserver-26.11pre1104938.6da3f247f92c.drv'.
```


### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
FAILED posthog/test/mcp/test_posthog_mcp.py::test_prepare_tool_result_delivers_into_call_tool_result_models[bare] - AttributeError: 'CallToolResult' object has no attribute 'structuredContent...
= 1 failed, 4199 passed, 170 skipped, 116 deselected, 176 warnings in 132.09s (0:02:12) =



================================== FAILURES ===================================
_____ test_prepare_tool_result_delivers_into_call_tool_result_models[bare] _____

wrapped = False

    @pytest.mark.parametrize("wrapped", [False, True], ids=["bare", "server-result"])
    def test_prepare_tool_result_delivers_into_call_tool_result_models(wrapped):
        if wrapped and not isinstance(ServerResult, type):
            pytest.skip("MCP SDK 2.x has no ServerResult wrapper")
        client, _ = make_client()
        client.prepare_tool_list([_sql_tool()])
        call = client.prepare_tool_call("execute-sql", {})
        call_result = CallToolResult(
            content=[TextContent(type="text", text="done")],
            structuredContent={"rows": []},
        )
        tool_result = ServerResult(call_result) if wrapped else call_result

        prepared = client.prepare_tool_result(tool_result, call)

        delivered = prepared.result.root if wrapped else prepared.result
        assert len(call_result.content) == 1
        assert delivered.content[-1].text == _handle_block(prepared.conversation_id)["text"]
>       assert delivered.structuredContent[MCP_INSTRUCTIONS_KEY] == {
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^
            "conversation_id": prepared.conversation_id
        }

posthog/test/mcp/test_posthog_mcp.py:605:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.10, NixOS, 26.11 (Zokor), 26.11pre1093329.8d71b6f9b2c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/i2jiibyl37g5gdgkg3gy4vrdylcqrag9-nixos/nixos`
 

### Notify maintainers

- happysalada

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/581042
