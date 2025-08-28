From: "thbemme" <thbemme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lm_sensors: Configuration in /etc/sensors.d ignored
Date: Thu, 28 Aug 2025 08:01:56 +0000
Message-ID: <437830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437830
X-GitHub-Login: thbemme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When defining a configuration file in /etc/sensors.d/ the settings are not being used when calling the app. I am sure this was working last year without any issues. 

Nix configuration:
```nix
_: {
  config = {
    environment.etc = {
      "sensors.d/msib450mpro.conf".text = ''
        chip "nct6795-isa-*"
          ignore in1
          ignore in4
          ignore in5
          ignore in6
          ignore in9
          ignore in10
          ignore in11
          ignore in12
          ignore in13
          ignore in14
          ignore fan1
          ignore fan4
          ignore fan5
          ignore temp4
          ignore temp5
          ignore temp6
          ignore temp8
          ignore temp9
          ignore temp10
          ignore temp11
          ignore temp12
          label fan2 "CPU Fan"
          ignore fan3 #"Case Fan"
          label in0 "Vcore"
          label in2 "AVCC"
          label in3 "+3.3V"
          label in7 "3VSB"
          label in8 "Vbat"
          set in2_min  3.3 * 0.90
          set in2_max  3.3 * 1.10
          set in3_min  3.3 * 0.90
          set in3_max  3.3 * 1.10
          set in7_min  3.3 * 0.90
          set in7_max  3.3 * 1.10
          set in8_min  3.0 * 0.90
          set in8_max  3.3 * 1.10
        chip "amdgpu-pci-*"
          label fan1 "GPU Fan"
      '';
    };
  };
}
```

### Steps to reproduce

- Define a config file in /etc/sensors.d directly or via Nix
- Call sensors CLI program
- Configuration was not used

### Expected behaviour

When deining a configration file in /etc/sensors.d the defined configuration should be used by the lm_sensors package

### Screenshots

_No response_

### Relevant log output

```console
Output without and parameters is missing the configuration:

(~) sensors
nct6795-isa-0a20
Adapter: ISA adapter
Vcore:                   1.05 V  (min =  +0.00 V, max =  +1.74 V)
in1:                     1.02 V  (min =  +0.00 V, max =  +0.00 V)  ALARM
AVCC:                    3.42 V  (min =  +0.00 V, max =  +0.00 V)  ALARM
+3.3V:                   3.39 V  (min =  +0.00 V, max =  +0.00 V)  ALARM
in4:                     1.02 V  (min =  +0.00 V, max =  +0.00 V)  ALARM
in5:                   152.00 mV (min =  +0.00 V, max =  +0.00 V)  ALARM
in6:                   896.00 mV (min =  +0.00 V, max =  +0.00 V)  ALARM
3VSB:                    3.41 V  (min =  +0.00 V, max =  +0.00 V)  ALARM
Vbat:                    3.31 V  (min =  +0.00 V, max =  +0.00 V)  ALARM
in9:                     1.84 V  (min =  +0.00 V, max =  +0.00 V)  ALARM
in10:                    0.00 V  (min =  +0.00 V, max =  +0.00 V)
in11:                  864.00 mV (min =  +0.00 V, max =  +0.00 V)  ALARM
in12:                    1.01 V  (min =  +0.00 V, max =  +0.00 V)  ALARM
in13:                  680.00 mV (min =  +0.00 V, max =  +0.00 V)  ALARM
in14:                    1.53 V  (min =  +0.00 V, max =  +0.00 V)  ALARM
fan1:                     0 RPM  (min =    0 RPM)
fan2:                   263 RPM  (min =    0 RPM)
fan3:                     0 RPM  (min =    0 RPM)
fan4:                     0 RPM  (min =    0 RPM)
fan5:                     0 RPM  (min =    0 RPM)
SYSTIN:                 +32.0°C  (high =  +0.0°C, hyst =  +0.0°C)  ALARM  sensor = CPU diode
CPUTIN:                 +30.0°C  (high = +115.0°C, hyst = +90.0°C)  sensor = thermistor
AUXTIN0:                +32.0°C  (high = +115.0°C, hyst = +90.0°C)  sensor = thermistor
AUXTIN1:               -128.0°C    sensor = thermistor
AUXTIN2:                +33.0°C    sensor = thermistor
AUXTIN3:                 -2.0°C    sensor = thermistor
SMBUSMASTER 0:          +35.5°C
PCH_CHIP_CPU_MAX_TEMP:   +0.0°C
PCH_CHIP_TEMP:           +0.0°C
PCH_CPU_TEMP:            +0.0°C
PCH_MCH_TEMP:            +0.0°C
Agent0 Dimm0:            +0.0°C
TSI0_TEMP:              +35.9°C
intrusion0:            ALARM
intrusion1:            ALARM
beep_enable:           disabled

nvme-pci-0100
Adapter: PCI adapter
Composite:    +39.9°C  (low  =  -5.2°C, high = +83.8°C)
                       (crit = +87.8°C)

k10temp-pci-00c3
Adapter: PCI adapter
Tctl:         +36.5°C
Tccd1:        +43.0°C

amdgpu-pci-2b00
Adapter: PCI adapter
vddgfx:        6.00 mV
fan1:           0 RPM  (min =    0 RPM, max = 3300 RPM)
edge:         +30.0°C  (crit = +110.0°C, hyst = -273.1°C)
                       (emerg = +115.0°C)
junction:     +33.0°C  (crit = +110.0°C, hyst = -273.1°C)
                       (emerg = +115.0°C)
mem:          +30.0°C  (crit = +105.0°C, hyst = -273.1°C)
                       (emerg = +110.0°C)
PPT:           4.00 W  (cap = 196.00 W)


Output with config file provided is working as excpected

 (~) sensors -c /etc/sensors.d/msib450mpro.conf
nct6795-isa-0a20
Adapter: ISA adapter
Vcore:           1.07 V  (min =  +0.00 V, max =  +1.74 V)
AVCC:            3.42 V  (min =  +0.00 V, max =  +0.00 V)  ALARM
+3.3V:           3.39 V  (min =  +0.00 V, max =  +0.00 V)  ALARM
3VSB:            3.41 V  (min =  +0.00 V, max =  +0.00 V)  ALARM
Vbat:            3.33 V  (min =  +0.00 V, max =  +0.00 V)  ALARM
CPU Fan:        265 RPM  (min =    0 RPM)
SYSTIN:         +33.0°C  (high =  +0.0°C, hyst =  +0.0°C)  ALARM  sensor = CPU diode
CPUTIN:         +31.0°C  (high = +115.0°C, hyst = +90.0°C)  sensor = thermistor
AUXTIN0:        +33.0°C  (high = +115.0°C, hyst = +90.0°C)  sensor = thermistor
SMBUSMASTER 0:  +38.5°C
TSI0_TEMP:      +38.6°C
intrusion0:    ALARM
intrusion1:    ALARM
beep_enable:   disabled

nvme-pci-0100
Adapter: PCI adapter
Composite:    +42.9°C  (low  =  -5.2°C, high = +83.8°C)
                       (crit = +87.8°C)

k10temp-pci-00c3
Adapter: PCI adapter
Tctl:         +38.5°C
Tccd1:        +44.8°C

amdgpu-pci-2b00
Adapter: PCI adapter
vddgfx:        6.00 mV
GPU Fan:        0 RPM  (min =    0 RPM, max = 3300 RPM)
edge:         +30.0°C  (crit = +110.0°C, hyst = -273.1°C)
                       (emerg = +115.0°C)
junction:     +34.0°C  (crit = +110.0°C, hyst = -273.1°C)
                       (emerg = +115.0°C)
mem:          +30.0°C  (crit = +105.0°C, hyst = -273.1°C)
                       (emerg = +110.0°C)
PPT:           5.00 W  (cap = 196.00 W)
```

### Additional context

There is already a discussion about the issue without any real solution to the problem: https://discourse.nixos.org/t/lm-sensor-config-in-25-05/64586

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.1-zen1, NixOS, 25.05 (Warbler), 25.05.20250823.b1b3291`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/x2k3b38vdbrpxsf262lpwlmpf8nggbxj-source`

### Notify maintainers

@pmeiyu 
@oxalica 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/437830
