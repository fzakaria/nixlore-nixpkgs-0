From: "Daisy-Volant" <Daisy-Volant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amazon-init: Does not wait for network to be operational
Date: Mon, 06 Oct 2025 15:07:34 +0000
Message-ID: <449166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449166
X-GitHub-Login: Daisy-Volant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When deploying an EC2 instance using the NixOS AMI, the `fetch-ec2-metadata.service` intermittently fails to due racing with dhcpd. This causes `/etc/ec2-metadata` to never be downloaded, therefore `/etc/ec2-metadata/user-data` is never populated, therefore `amazon-init` cannot load the NixOS configuration from the user-data.

It also seems like the retry logic in `ec2-metadata-fetcher.sh` is broken, as seen by the below logs.

### Steps to reproduce

1. Start an EC2 instance with the AWS API, providing a bash script in the userData field.
2. SSH onto the EC2 instance.
3. Observe that sometimes  `/etc/ec2-metadata/user-data` is missing.

You will also see logs like below.


### Expected behaviour

`fetch-ec2-metadata.service` loops until network is online

### Screenshots

_No response_

### Relevant log output

```console
Oct 06 13:27:37 nixos systemd[1]: Started DHCP Client.
Oct 06 13:27:37 nixos systemd[1]: Reached target Network is Online.
Oct 06 13:27:37 nixos systemd[1]: Started Agent to enable remote management of your Amazon EC2 instance configuration.
Oct 06 13:27:37 nixos systemd[1]: Starting fetch-ec2-metadata.service...
Oct 06 13:27:37 nixos fetch-ec2-metadata-start[1069]: (attempt 1/3) getting an EC2 instance metadata service v2 token...
Oct 06 13:27:38 nixos fetch-ec2-metadata-start[1073]: curl: (7) Failed to connect to 169.254.169.254 port 80 after 0 ms: Could not connect to server
Oct 06 13:27:38 nixos fetch-ec2-metadata-start[1069]: failed to fetch an IMDS2v token.
Oct 06 13:27:38 nixos fetch-ec2-metadata-start[1069]: (attempt 1/10) validating the EC2 instance metadata service v2 token...
Oct 06 13:27:38 nixos fetch-ec2-metadata-start[1084]: curl: (7) Failed to connect to 169.254.169.254 port 80 after 0 ms: Could not connect to server
Oct 06 13:27:38 nixos fetch-ec2-metadata-start[1069]: getting EC2 instance metadata...
Oct 06 13:27:38 nixos fetch-ec2-metadata-start[1085]: curl: (7) Failed to connect to 169.254.169.254 port 80 after 0 ms: Could not connect to server
Oct 06 13:27:38 nixos fetch-ec2-metadata-start[1087]: curl: (7) Failed to connect to 169.254.169.254 port 80 after 0 ms: Could not connect to server
Oct 06 13:27:38 nixos fetch-ec2-metadata-start[1088]: curl: (7) Failed to connect to 169.254.169.254 port 80 after 0 ms: Could not connect to server
Oct 06 13:27:38 nixos fetch-ec2-metadata-start[1089]: curl: (7) Failed to connect to 169.254.169.254 port 80 after 0 ms: Could not connect to server
Oct 06 13:27:38 nixos systemd[1]: fetch-ec2-metadata.service: Deactivated successfully.
Oct 06 13:27:38 nixos systemd[1]: Finished fetch-ec2-metadata.service.
Oct 06 13:27:38 nixos systemd[1]: fetch-ec2-metadata.service: Consumed 38ms CPU time, 6.6M memory peak, 4.2M read from disk.
Oct 06 13:27:38 nixos systemd[1]: Starting Apply EC2 Data...
Oct 06 13:27:38 nixos apply-ec2-data-start[1091]: setting host name...
Oct 06 13:27:38 nixos apply-ec2-data-start[1091]: obtaining SSH key...
Oct 06 13:27:38 nixos systemd[1]: Finished Apply EC2 Data.
Oct 06 13:27:38 nixos systemd[1]: Started SSH Daemon.
Oct 06 13:27:38 nixos systemd[1]: Starting Print SSH Host Key...
Oct 06 13:27:38 nixos sshd[1098]: Server listening on 0.0.0.0 port 22.
Oct 06 13:27:38 nixos sshd[1098]: Server listening on :: port 22.
Oct 06 13:27:38 nixos systemd[1]: Finished Print SSH Host Key.
Oct 06 13:27:38 nixos systemd[1]: Reached target Multi-User System.
Oct 06 13:27:38 nixos systemd[1]: Starting Reconfigure the system from EC2 userdata on startup...
Oct 06 13:27:38 nixos amazon-init-start[1103]: attempting to fetch configuration from EC2 user data...
Oct 06 13:27:38 nixos amazon-init-start[1103]: /nix/store/m1sbcmck24b1pz77jmggjvmdih6gvl9a-unit-script-amazon-init-start/bin/amazon-init-start: line 17: /etc/ec2-metadata/user-data: No such file or directory
Oct 06 13:27:38 nixos amazon-init-start[1103]: no user data is available
Oct 06 13:27:38 nixos systemd[1]: Finished Reconfigure the system from EC2 userdata on startup.
Oct 06 13:27:38 nixos systemd[1]: Startup finished in 9.584s (kernel) + 16.529s (userspace) = 26.114s.
Oct 06 13:27:39 nixos dhcpcd[1034]: enp39s0: leased 10.0.0.166 for 3600 seconds
Oct 06 13:27:39 nixos dhcpcd[1034]: enp39s0: adding route to 10.0.0.0/24
Oct 06 13:27:39 nixos dhcpcd[1034]: enp39s0: adding default route via 10.0.0.1
```

### Additional context

We are launching the EC2 instance and other AWS infra via Pulumi, but we cannot share this code.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.48, NixOS, 25.05 (Warbler), 25.05.810395.25e53aa156d4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/4kibnrj0dfbjwzcg2706gkn235igf9nd-nixos-25.05.810395.25e53aa156d4/nixos`

### Notify maintainers

@arianvp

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
GitHub: https://github.com/NixOS/nixpkgs/issues/449166
