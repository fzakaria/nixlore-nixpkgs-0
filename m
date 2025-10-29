From: "Elinvention" <Elinvention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-assistant: TypeError: ClientXMPP.connect() got an unexpected keyword argument 'force_starttls'
Date: Wed, 29 Oct 2025 20:07:56 +0000
Message-ID: <456809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456809
X-GitHub-Login: Elinvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I've been using the xmpp module in home-assistant and a few months back I noticed that I don't get messages via xmpp anymore. Today I started debugging the issue and found the stacktrace below.

### Steps to reproduce

1. Configure home assistant like this:
```
notify = [
  {
    name = "Jabber";
    platform = "xmpp";
    sender = "hass@example.org";
    password = "password";
    recipient = [
      "me@example.org"
    ];
  }
];
```
2. try to send a message via developer tools -> actions

### Expected behaviour

home-assistant should send messages via xmpp

### Screenshots

_No response_

### Relevant log output
```console
2025-10-29 20:17:53.788 ERROR (MainThread) [homeassistant.components.websocket_api.http.connection] [131388078244544] Error handling message: Unknown error (unknown_error) elia from 192.168.199.110 (Mozilla/5.0 (X11; Linux x86_64; rv:144.0) Gecko/20100101 Firefox/144.0)                                                                                                                                                              
Traceback (most recent call last):                                                                                                                                                                                                                                                                                                                                                                                                          
  File "/nix/store/3940paqr10r5g9387p7nf5v2fbf7xmv8-homeassistant-2025.5.2/lib/python3.13/site-packages/homeassistant/components/websocket_api/decorators.py", line 28, in _handle_async_response
    await func(hass, connection, msg)
  File "/nix/store/3940paqr10r5g9387p7nf5v2fbf7xmv8-homeassistant-2025.5.2/lib/python3.13/site-packages/homeassistant/components/websocket_api/commands.py", line 821, in handle_execute_script
    script_result = await script_obj.async_run(
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^
        msg.get("variables"), context=context
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/3940paqr10r5g9387p7nf5v2fbf7xmv8-homeassistant-2025.5.2/lib/python3.13/site-packages/homeassistant/helpers/script.py", line 1836, in async_run
    return await asyncio.shield(create_eager_task(run.async_run()))
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3940paqr10r5g9387p7nf5v2fbf7xmv8-homeassistant-2025.5.2/lib/python3.13/site-packages/homeassistant/helpers/script.py", line 460, in async_run
    await self._async_step(log_exceptions=False)
  File "/nix/store/3940paqr10r5g9387p7nf5v2fbf7xmv8-homeassistant-2025.5.2/lib/python3.13/site-packages/homeassistant/helpers/script.py", line 526, in _async_step
    self._handle_exception(
    ~~~~~~~~~~~~~~~~~~~~~~^
        ex, continue_on_error, self._log_exceptions or log_exceptions
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/3940paqr10r5g9387p7nf5v2fbf7xmv8-homeassistant-2025.5.2/lib/python3.13/site-packages/homeassistant/helpers/script.py", line 556, in _handle_exception
    raise exception
  File "/nix/store/3940paqr10r5g9387p7nf5v2fbf7xmv8-homeassistant-2025.5.2/lib/python3.13/site-packages/homeassistant/helpers/script.py", line 524, in _async_step
    await getattr(self, handler)()
  File "/nix/store/3940paqr10r5g9387p7nf5v2fbf7xmv8-homeassistant-2025.5.2/lib/python3.13/site-packages/homeassistant/helpers/script.py", line 1012, in _async_step_call_service
    response_data = await self._async_run_long_action(
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    ...<9 lines>...
    )
    ^
  File "/nix/store/3940paqr10r5g9387p7nf5v2fbf7xmv8-homeassistant-2025.5.2/lib/python3.13/site-packages/homeassistant/helpers/script.py", line 624, in _async_run_long_action
    return await long_task
           ^^^^^^^^^^^^^^^
  File "/nix/store/3940paqr10r5g9387p7nf5v2fbf7xmv8-homeassistant-2025.5.2/lib/python3.13/site-packages/homeassistant/core.py", line 2802, in async_call
    response_data = await coro
                    ^^^^^^^^^^
  File "/nix/store/3940paqr10r5g9387p7nf5v2fbf7xmv8-homeassistant-2025.5.2/lib/python3.13/site-packages/homeassistant/core.py", line 2845, in _execute_service
    return await target(service_call)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3940paqr10r5g9387p7nf5v2fbf7xmv8-homeassistant-2025.5.2/lib/python3.13/site-packages/homeassistant/components/notify/legacy.py", line 256, in _async_notify_message_service
    await self.async_send_message(**kwargs)
  File "/nix/store/3940paqr10r5g9387p7nf5v2fbf7xmv8-homeassistant-2025.5.2/lib/python3.13/site-packages/homeassistant/components/xmpp/notify.py", line 110, in async_send_message
    await async_send_message(
    ...<10 lines>...
    )
  File "/nix/store/3940paqr10r5g9387p7nf5v2fbf7xmv8-homeassistant-2025.5.2/lib/python3.13/site-packages/homeassistant/components/xmpp/notify.py", line 378, in async_send_message
    SendNotificationBot()
    ~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/3940paqr10r5g9387p7nf5v2fbf7xmv8-homeassistant-2025.5.2/lib/python3.13/site-packages/homeassistant/components/xmpp/notify.py", line 166, in __init__
    self.connect(force_starttls=self.force_starttls, use_ssl=False)
    ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
TypeError: ClientXMPP.connect() got an unexpected keyword argument 'force_starttls'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.44, NixOS, 25.05 (Warbler), 25.05.20250831.b4c2c57`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"home-manager-25.05.tar.gz, nixos-25.05-small, nixos-unstable"`
 - nixpkgs: `/nix/store/lc5bxq4vsgpjjc7i9phdm8s0bxjz0drm-source`

### Notify maintainers

@dotlambda @fabaff @mweinelt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456809
