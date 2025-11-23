From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/systemd-confinement: Service fails when running an instanced service in parallel
Date: Sun, 23 Nov 2025 17:05:09 +0000
Message-ID: <464323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464323
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When using `confinement.enable = true` for an instanced systemd service, the 2nd instance will fail to start if the 1st instance is still running.

This only happens with `confinement.enable = true;`. Removing this option causes both service instances to succeed. Maybe this happens because the `/run/confinement/fortune` directory is shared between the instances.

### Steps to reproduce

The following nixos test reproduces this issue:
```nix
with import <nixpkgs> {};

let
  testScript = writeShellScriptBin "call-fortune-twice" ''
    nc -Uv /run/fortune.sock < /dev/null > output1 &
    child1=$!

    # Wait a second to make the problem reproducible
    sleep 1
    nc -Uv /run/fortune.sock < /dev/null > output2 &
    child2=$!

    wait $child1
    wait $child2

    if ! [ -s output1 ]; then
      echo "1st call failed"
      exit 1
    fi
    if ! [ -s output2 ]; then
      echo "2nd call failed"
      exit 1
    fi

    cat output1 output2
  '';
in

testers.runNixOSTest {
  name = "sandbox-host-nixos-test";

  nodes.machine = {
    environment.systemPackages = [
      netcat
      testScript
    ];

    systemd.sockets.fortune = {
      wantedBy = [ "sockets.target" ];

      socketConfig = {
        ListenStream = "/run/fortune.sock";
        Accept = true;
      };
    };

    systemd.services."fortune@" = {
      script = ''
        ${coreutils}/bin/sleep 5
        exec ${fortune}/bin/fortune
      '';

      serviceConfig = {
        StandardInput = "socket";
        StandardOutput = "socket";
        StandardError = "journal";
      };

      confinement.enable = true;
    };
  };

  testScript = ''
    machine.wait_for_unit("fortune.socket")
    print(machine.succeed("call-fortune-twice"))
  '';
}
```
### Expected behaviour

Instanced services should work with confinement.

### Screenshots

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/3bc4g4mcim26wr2jyag127h9mfh1nld7-vm-test-run-sandbox-host-nixos-test.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/71rk69navjn3f7gkagzd963cyipsnyss-vm-test-run-sandbox-host-nixos-test
       Last 25 log lines:
       > machine # [    7.598138] dhcpcd[756]: eth0: adding address fec0::5054:ff:fe12:3456/64
       > machine # [    7.599140] dhcpcd[756]: eth0: adding route to fec0::/64
       > machine # [    7.599980] dhcpcd[756]: eth0: adding default route via fe80::2
       > machine # [    9.753365] systemd[1]: fortune@0-1-715_1015-0.service: Deactivated successfully.
       > machine # [   10.299898] dhcpcd[756]: eth0: leased 10.0.2.15 for 86400 seconds
       > machine # [   10.300961] dhcpcd[756]: eth0: adding route to 10.0.2.0/24
       > machine # [   10.301971] dhcpcd[756]: eth0: adding default route via 10.0.2.2
       > machine # [   10.348067] systemd[1]: Started DHCP Client.
       > machine # [   10.349990] systemd[1]: Reached target Multi-User System.
       > machine # [   10.350974] systemd[1]: Startup finished in 1.887s (kernel) + 8.462s (userspace) = 10.349s.
       > machine # [   10.592632] fortune_-start[811]: /nix/store/5l16d0kacqkgasbr2zj2ifsky2rg1pmq-unit-script-fortune_-start/bin/fortune_-start: line 5: /nix/store/n9cij59jwv604k3w9gqqzdsbqv5nwvb7-fortune-mod-3.24.0/bin/fortune: No such file or directory
       > machine # [   10.596514] systemd[1]: fortune@1-2-810_1110-0.service: Main process exited, code=exited, status=127/n/a
       > machine # [   10.598365] systemd[1]: fortune@1-2-810_1110-0.service: Failed with result 'exit-code'.
       > machine: output: 2nd call failed
       >
       > !!! Traceback (most recent call last):
       > !!!   File "<string>", line 2, in <module>
       > !!!     print(machine.succeed("call-fortune-twice"))
       > !!! 
       > !!! RequestedAssertionFailed: command `call-fortune-twice` failed (exit code 1)
       > cleanup
       > kill machine (pid 9)
       > qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/bin/python3.13)
       > kill vlan (pid 7)
       > (finished: cleanup, in 0.01 seconds)
       For full logs, run:
         nix log /nix/store/3bc4g4mcim26wr2jyag127h9mfh1nld7-vm-test-run-sandbox-host-nixos-test.drv
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.11 (Xantusia), 25.11.20251102.b3d51a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/1wnxdqr2n1pj80lirh9pzsymslx8zd9l-source`

### Notify maintainers

@aszlig

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/464323
