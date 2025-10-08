From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spark: initialize 4.0.1 as spark_4_0 and update default vers.
Date: Wed, 08 Oct 2025 02:20:23 +0000
Message-ID: <441064.c3379333583@nixpkgs.nixlore.dev>
In-Reply-To: <441064@nixpkgs.nixlore.dev>
References: <441064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441064#issuecomment-3379333583
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hadoop is broken on master again, but rebasing your PR on the hadoop branch from my PR works
```
commit 0b59ac024c1809513e90277797c0332a66f807cd (HEAD)
Author: C4 Patino <c4patino@gmail.com>
Date:   Sun Sep 7 17:45:59 2025 -0500

    spark: 3.5.5 -> 4.0.1

commit 877bf177722b7a1e647b330bb87e02b819ef4779
Author: C4 Patino <c4patino@gmail.com>
Date:   Sun Sep 7 17:45:37 2025 -0500

    spark_4_0: init at 4.0.1

commit c3c9b51017efaa50fcf917c731a01f0761ae73fa (origin/hadoop)
Author: illustris <rharikrishnan95@gmail.com>
Date:   Sat Sep 13 21:48:09 2025 +0530

    hadoop: 3.4.1 -> 3.4.2, use jdk21

    - Update hadoop to 3.4.2
    - Switch from jdk11 to jdk21
    - Add support for lean variant builds
    - Replace netstat with ss in tests
```
```
vm-test-run-spark> worker: must succeed: cp -r /tmp/shared/tmpiwb7m79h/00s8zdkcvw17fb4cazssr5m9fzjbhfyz-spark_sample.py /spark_sample.py
vm-test-run-spark> worker: (finished: must succeed: cp -r /tmp/shared/tmpiwb7m79h/00s8zdkcvw17fb4cazssr5m9fzjbhfyz-spark_sample.py /spark_sample.py, in 0.03 seconds)
vm-test-run-spark> worker: must succeed: curl -sSfkL http://master:8080/
vm-test-run-spark> worker: (finished: must succeed: curl -sSfkL http://master:8080/, in 0.26 seconds)
vm-test-run-spark> worker: must succeed: spark-submit --version | systemd-cat
vm-test-run-spark> worker # WARNING: Using incubator modules: jdk.incubator.vector
vm-test-run-spark> worker # [   11.936538] dhcpcd[783]: eth0: leased 10.0.2.15 for 86400 seconds
vm-test-run-spark> worker # [   11.936943] dhcpcd[783]: eth0: adding route to 10.0.2.0/24
vm-test-run-spark> worker # [   11.937331] dhcpcd[783]: eth0: adding default route via 10.0.2.2
vm-test-run-spark> worker # [   12.081549] systemd[1]: Started DHCP Client.
vm-test-run-spark> worker # [   12.081876] systemd[1]: Reached target Multi-User System.
vm-test-run-spark> worker # [   12.086592] systemd[1]: Startup finished in 2.124s (kernel) + 9.957s (userspace) = 12.081s.
vm-test-run-spark> worker # Welcome to
vm-test-run-spark> worker #       ____              __
vm-test-run-spark> worker #      / __/__  ___ _____/ /__
vm-test-run-spark> worker #     _\ \/ _ \/ _ `/ __/  '_/
vm-test-run-spark> worker #    /___/ .__/\_,_/_/ /_/\_\   version 4.0.1
vm-test-run-spark> worker #       /_/
vm-test-run-spark> worker #
vm-test-run-spark> worker # Using Scala version 2.13.16, OpenJDK 64-Bit Server VM, 21.0.8
vm-test-run-spark> worker # Branch HEAD
vm-test-run-spark> worker # Compiled by user runner on 2025-09-02T03:41:26Z
vm-test-run-spark> worker # Revision 29434ea766b0fc3c3bf6eaadb43a8f931133649e
vm-test-run-spark> worker # Url https://github.com/apache/spark
vm-test-run-spark> worker # Type --help for more information.
vm-test-run-spark> worker: (finished: must succeed: spark-submit --version | systemd-cat, in 3.78 seconds)
vm-test-run-spark> worker: must succeed: spark-submit --master spark://master:7077 --executor-memory 512m --executor-cores 1 /spark_sample.py
vm-test-run-spark> worker # WARNING: Using incubator modules: jdk.incubator.vector
vm-test-run-spark> worker: (finished: must succeed: spark-submit --master spark://master:7077 --executor-memory 512m --executor-cores 1 /spark_sample.py, in 23.13 seconds)
vm-test-run-spark> (finished: run the VM test script, in 47.12 seconds)
vm-test-run-spark> test script finished in 47.19s
vm-test-run-spark> cleanup
vm-test-run-spark> kill machine (pid 11)
vm-test-run-spark> qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13)
vm-test-run-spark> kill machine (pid 47)
vm-test-run-spark> qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13)
vm-test-run-spark> kill vlan (pid 9)
vm-test-run-spark> (finished: cleanup, in 0.01 seconds)
```
It is however broken on aarch64-linux because of the same JDK and minor version juggling we had to do for hadoop. Can you apply this patch? [spark_jdk_version_fix.patch](https://github.com/user-attachments/files/22757621/spark_jdk_version_fix.patch)

The test runs fine on arm after applying that:
```
vm-test-run-spark> worker: (finished: waiting for unit spark-worker.service, in 9.50 seconds)
vm-test-run-spark> worker: must succeed: mkdir -p /tmp/shared/tmpb935heru
vm-test-run-spark> worker: (finished: must succeed: mkdir -p /tmp/shared/tmpb935heru, in 0.02 seconds)
vm-test-run-spark> worker: must succeed: mkdir -p /
vm-test-run-spark> worker: (finished: must succeed: mkdir -p /, in 0.02 seconds)
vm-test-run-spark> worker: must succeed: cp -r /tmp/shared/tmpb935heru/00s8zdkcvw17fb4cazssr5m9fzjbhfyz-spark_sample.py /spark_sample.py
vm-test-run-spark> worker: (finished: must succeed: cp -r /tmp/shared/tmpb935heru/00s8zdkcvw17fb4cazssr5m9fzjbhfyz-spark_sample.py /spark_sample.py, in 0.03 seconds)
vm-test-run-spark> worker: must succeed: curl -sSfkL http://master:8080/
vm-test-run-spark> worker: (finished: must succeed: curl -sSfkL http://master:8080/, in 0.26 seconds)
vm-test-run-spark> worker: must succeed: spark-submit --version | systemd-cat
vm-test-run-spark> worker # WARNING: Using incubator modules: jdk.incubator.vector
vm-test-run-spark> worker # [   12.396629] dhcpcd[741]: eth0: leased 10.0.2.15 for 86400 seconds
vm-test-run-spark> worker # [   12.397283] dhcpcd[741]: eth0: adding route to 10.0.2.0/24
vm-test-run-spark> worker # [   12.397794] dhcpcd[741]: eth0: adding default route via 10.0.2.2
vm-test-run-spark> worker # [   12.565915] systemd[1]: Started DHCP Client.
vm-test-run-spark> worker # [   12.570110] systemd[1]: Reached target Multi-User System.
vm-test-run-spark> worker # [   12.570661] systemd[1]: Startup finished in 1.672s (kernel) + 10.894s (userspace) = 12.566s.
vm-test-run-spark> worker # Welcome to
vm-test-run-spark> worker #       ____              __
vm-test-run-spark> worker #      / __/__  ___ _____/ /__
vm-test-run-spark> worker #     _\ \/ _ \/ _ `/ __/  '_/
vm-test-run-spark> worker #    /___/ .__/\_,_/_/ /_/\_\   version 4.0.1
vm-test-run-spark> worker #       /_/
vm-test-run-spark> worker #
vm-test-run-spark> worker # Using Scala version 2.13.16, OpenJDK 64-Bit Server VM, 21.0.8
vm-test-run-spark> worker # Branch HEAD
vm-test-run-spark> worker # Compiled by user runner on 2025-09-02T03:41:26Z
vm-test-run-spark> worker # Revision 29434ea766b0fc3c3bf6eaadb43a8f931133649e
vm-test-run-spark> worker # Url https://github.com/apache/spark
vm-test-run-spark> worker # Type --help for more information.
vm-test-run-spark> worker: (finished: must succeed: spark-submit --version | systemd-cat, in 4.79 seconds)
vm-test-run-spark> worker: must succeed: spark-submit --master spark://master:7077 --executor-memory 512m --executor-cores 1 /spark_sample.py
vm-test-run-spark> worker # WARNING: Using incubator modules: jdk.incubator.vector
vm-test-run-spark> worker: (finished: must succeed: spark-submit --master spark://master:7077 --executor-memory 512m --executor-cores 1 /spark_sample.py, in 30.52 seconds)
vm-test-run-spark> (finished: run the VM test script, in 54.29 seconds)
vm-test-run-spark> test script finished in 54.35s
vm-test-run-spark> cleanup
vm-test-run-spark> kill machine (pid 11)
vm-test-run-spark> qemu-system-aarch64: terminating on signal 15 from pid 8 (/nix/store/a65r9k46dxhyx2gn60bpx7j62anjdjr7-python3-3.13.7/bin/python3.13)
vm-test-run-spark> kill machine (pid 40)
vm-test-run-spark> qemu-system-aarch64: terminating on signal 15 from pid 8 (/nix/store/a65r9k46dxhyx2gn60bpx7j62anjdjr7-python3-3.13.7/bin/python3.13)
vm-test-run-spark> kill vlan (pid 9)
vm-test-run-spark> (finished: cleanup, in 0.01 seconds)
```
As for the broken hadoop package in master, WIP PR here: https://github.com/NixOS/nixpkgs/pull/449767
