From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/libvirtd: swtpm fails to create statedir (/var/lib/swtpm-localca)
Date: Wed, 01 Jul 2026 06:33:42 +0000
Message-ID: <537295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537295
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Starting a domain  in virt-manager with TPM v2.0 hardware fails with libvirt error:

```
Could not run '/nix/store/wbhgwspwy0nmm5vzm2cq4qqv2i7la0cr-swtpm-0.10.1/bin/swtpm_setup'. exitstatus: 1; Check error log '/var/log/swtpm/libvirt/qemu/fedora43-swtpm.log' for details.
```

`/var/log/swtpm/libvirt/qemu/fedora43-swtpm.log`:
```
Starting vTPM manufacturing as tss:tss @ Wed 01 Jul 2026 07:02:30 AM CEST
Apply profile: {"Name": "default-v1"}
Active profile: {"Name":"default-v1","StateFormatLevel":7,"Commands":"0x11f-0x122,0x124-0x12e,0x130-0x140,0x142-0x159,0x15b-0x15e,0x160-0x165,0x167-0x174,0x176-0x178,0x17a-0x193,0x197,0x199-0x19c","Algorithms":"rsa,rsa-min-size=1024,tdes,tdes-min-size=128,sha1,hmac,aes,aes-min-size=128,mgf1,keyedhash,xor,sha256,sha384,sha512,null,rsassa,rsaes,rsapss,oaep,ecdsa,ecdh,ecdaa,sm2,ecschnorr,ecmqv,kdf1-sp800-56a,kdf2,kdf1-sp800-108,ecc,ecc-min-size=192,ecc-nist,ecc-bn,ecc-sm2-p256,symcipher,camellia,camellia-min-size=128,cmac,ctr,ofb,cbc,cfb,ecb","Description":"This profile enables all libtpms v0.10-supported commands and algorithms. This profile is compatible with libtpms >= v0.10."}
Successfully created RSA 2048 EK with handle 0x81010001.
  Invoking /nix/store/wbhgwspwy0nmm5vzm2cq4qqv2i7la0cr-swtpm-0.10.1/bin/swtpm_localca --type ek --ek ca81d026c92c4f88bc93aec967aab5d22b87be3a64d1304f4b1fda7c25635441f7ceae63b44ed488c3237f5fd2d17e61e20bad32ce8c11e92648bc269d0b796e5a990aed2591e813f1f4c0056a81ee598e53bf03eb9ce8d6b3daf327f04c4744263807634947843e99560d963bd9b967e4bfea83c58cbc619763e2fe1749b0b33950571aac9c3afb4cce00b244090c5d4ec1ba8cd8c2152f6b66c2a78522de033e66bc97a37297ae4b0881ae4941a204b52dd48a18857c6b93f36ce4dfaed112dc0f82d7b3d9b469f7f66cc6b4065444b6b08dcede9d1624c24c985048226e2a79fc40f11d02483201ecc5cc8b1ec2316decca96e1702a54ff5f90ef53df9cf7 --dir /tmp/swtpm_setup.certs.2P4NR3 --logfile /var/log/swtpm/libvirt/qemu/fedora43-swtpm.log --vmid fedora43:98dcddd9-8d93-4526-9cc7-a6f45e9a9dd2 --tpm-spec-family 2.0 --tpm-spec-level 0 --tpm-spec-revision 183 --tpm-manufacturer id:00001014 --tpm-model swtpm --tpm-version id:20240125 --tpm2 --configfile /nix/store/wbhgwspwy0nmm5vzm2cq4qqv2i7la0cr-swtpm-0.10.1/etc/swtpm-localca.conf --optsfile /nix/store/wbhgwspwy0nmm5vzm2cq4qqv2i7la0cr-swtpm-0.10.1/etc/swtpm-localca.options
Creating swtpm-localca dir '/var/lib/swtpm-localca'.
Could not create directory for 'statedir': Permission denied
swtpm_localca exit with status 1:
An error occurred. Authoring the TPM state failed.
Error getting next filename: No child processes
Ending vTPM manufacturing @ Wed 01 Jul 2026 07:02:30 AM CEST
```

`/var/lib/swtpm-localca` doesn't exist and `swtpm_setup` executing as user `tss` has no permission to create this directory.

## Workaround

`mkdir /var/lib/swtpm-localca && chown tss:tss /var/lib/swtpm-localca`

### Steps to reproduce

1. enable libvirtd & swtpm

```nix
{ 
  libvirtd = {
    enable = true;
    qemu.swtpm.enable = true;
  };
}
```

2. create a domain with TPM2 hardware. (I used the preset `Fedora 43` and manually added tpm2)
3. start domain and observe error

### Expected behaviour

domains with tpm configured just work.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.2, NixOS, 26.11 (Zokor), 26.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/9y32dfhq48zfs0457l79k3l9bkcaz5hz-nixos-25.11/nixos`

### Notify maintainers

no maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/537295
